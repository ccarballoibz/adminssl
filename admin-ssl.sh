#!/bin/bash

#######################################################################################################

############################### Author: Christian Carballo Ibáñez #####################################

#######################################################################################################



gen_ac() {

	echo -e "

	######################################################################

	################# Generacion de Autoridad Certificadora ##############

	######################################################################
	"
	read -p "Nombre directorio ssl Autoridad Certificadora ej: guadalpenaAC: " myAC
	mkdir /etc/ssl/$myAC
	read -p "Pais ej: ES: " pais
	read -p "Provincia: " provincia
	read -p "Localidad: " localidad
	read -p "Nombre organizacion ej: Autoridad Certificadora Sierra de Cadiz: " norg
	read -p  "Nombre de la unidad organizativa ej: Dpto. De Criptografia: " uorg
	read -p "CommonName: " commonam
	read -p "E-mail: " email
	echo -e "

# OpenSSL example configuration file.
# This is mostly being used for generation of certificate requests.
#

# Note that you can include other files from the main configuration
# file using the .include directive.
#.include filename

# This definition stops the following lines choking if HOME isn't
# defined.
HOME			= .

# Extra OBJECT IDENTIFIER info:
#oid_file		= $ENV::HOME/.oid
oid_section		= new_oids

# To use this configuration file with the '-extfile' option of the
# 'openssl x509' utility, name here the section containing the
# X.509v3 extensions to use:
# extensions		=
# (Alternatively, use a configuration file that has only
# X.509v3 extensions in its main [= default] section.)

[ new_oids ]

# We can add new OIDs in here for use by 'ca', 'req' and 'ts'.
# Add a simple OID like this:
# testoid1=1.2.3.4
# Or use config file substitution like this:
# testoid2=${testoid1}.5.6

# Policies used by the TSA examples.
tsa_policy1 = 1.2.3.4.1
tsa_policy2 = 1.2.3.4.5.6
tsa_policy3 = 1.2.3.4.5.7

####################################################################
[ ca ]
default_ca	= CA_default		# The default ca section

####################################################################
[ CA_default ]

dir		= /etc/ssl/$myAC		# Where everything is kept
certs		= $dir/certs		# Where the issued certs are kept
crl_dir		= $dir/crl		# Where the issued crl are kept
database	= $dir/index.txt	# database index file.
#unique_subject	= no			# Set to 'no' to allow creation of
					# several certs with same subject.
new_certs_dir	= $dir/newcerts		# default place for new certs.

certificate	= $dir/cacert.pem 	# The CA certificate
serial		= $dir/serial 		# The current serial number
crlnumber	= $dir/crlnumber	# the current crl number
					# must be commented out to leave a V1 CRL
crl		= $dir/crl.pem 		# The current CRL
private_key	= $dir/private/cakey.pem# The private key

x509_extensions	= usr_cert		# The extensions to add to the cert

# Comment out the following two lines for the 'traditional'
# (and highly broken) format.
name_opt 	= ca_default		# Subject Name options
cert_opt 	= ca_default		# Certificate field options

# Extension copying option: use with caution.
# copy_extensions = copy

# Extensions to add to a CRL. Note: Netscape communicator chokes on V2 CRLs
# so this is commented out by default to leave a V1 CRL.
# crlnumber must also be commented out to leave a V1 CRL.
# crl_extensions	= crl_ext

default_days	= 365			# how long to certify for
default_crl_days= 30			# how long before next CRL
default_md	= default		# use public key default MD
preserve	= no			# keep passed DN ordering

# A few difference way of specifying how similar the request should look
# For type CA, the listed attributes must be the same, and the optional
# and supplied fields are just that :-)
policy		= policy_match

# For the CA policy
[ policy_match ]
countryName		= match
stateOrProvinceName	= match
organizationName	= match
organizationalUnitName	= optional
commonName		= supplied
emailAddress		= optional

# For the 'anything' policy
# At this point in time, you must list all acceptable 'object'
# types.
[ policy_anything ]
countryName		= optional
stateOrProvinceName	= optional
localityName		= optional
organizationName	= optional
organizationalUnitName	= optional
commonName		= supplied
emailAddress		= optional

####################################################################
[ req ]
default_bits		= 2048
default_keyfile 	= privkey.pem
distinguished_name	= req_distinguished_name
attributes		= req_attributes
x509_extensions	= v3_ca	# The extensions to add to the self signed cert

# Passwords for private keys if not present they will be prompted for
# input_password = secret
# output_password = secret

# This sets a mask for permitted string types. There are several options.
# default: PrintableString, T61String, BMPString.
# pkix	 : PrintableString, BMPString (PKIX recommendation before 2004)
# utf8only: only UTF8Strings (PKIX recommendation after 2004).
# nombstr : PrintableString, T61String (no BMPStrings or UTF8Strings).
# MASK:XXXX a literal mask value.
# WARNING: ancient versions of Netscape crash on BMPStrings or UTF8Strings.
string_mask = utf8only

# req_extensions = v3_req # The extensions to add to a certificate request

[ req_distinguished_name ]
countryName			= Country Name (2 letter code)
countryName_default		= $pais
countryName_min			= 2
countryName_max			= 2

stateOrProvinceName		= State or Province Name (full name)
stateOrProvinceName_default	= $provincia

localityName			= Locality Name (eg, city)
localityName_default	= $localidad
0.organizationName		= Organization Name (eg, company)
0.organizationName_default	= $norg

# we can do this but it is not needed normally :-)
#1.organizationName		= Second Organization Name (eg, company)
#1.organizationName_default	= World Wide Web Pty Ltd

organizationalUnitName		= Organizational Unit Name (eg, section)
organizationalUnitName_default	= $uorg

commonName			= Common Name (e.g. server FQDN or YOUR name)
commonName_default 	=	$commonam
commonName_max			= 64

emailAddress			= Email Address
emailAddress_default 	= $email
emailAddress_max		= 64

# SET-ex3			= SET extension number 3

[ req_attributes ]
challengePassword		= A challenge password
challengePassword_min		= 4
challengePassword_max		= 20

unstructuredName		= An optional company name

[ usr_cert ]

# These extensions are added when 'ca' signs a request.

# This goes against PKIX guidelines but some CAs do it and some software
# requires this to avoid interpreting an end user certificate as a CA.

basicConstraints=CA:FALSE

# Here are some examples of the usage of nsCertType. If it is omitted
# the certificate can be used for anything *except* object signing.

# This is OK for an SSL server.
# nsCertType			= server

# For an object signing certificate this would be used.
# nsCertType = objsign

# For normal client use this is typical
# nsCertType = client, email

# and for everything including object signing:
# nsCertType = client, email, objsign

# This is typical in keyUsage for a client certificate.
# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

# This will be displayed in Netscape's comment listbox.
nsComment			= 'OpenSSL Generated Certificate'

# PKIX recommendations harmless if included in all certificates.
subjectKeyIdentifier=hash
authorityKeyIdentifier=keyid,issuer

# This stuff is for subjectAltName and issuerAltname.
# Import the email address.
# subjectAltName=email:copy
# An alternative to produce certificates that aren't
# deprecated according to PKIX.
# subjectAltName=email:move

# Copy subject details
# issuerAltName=issuer:copy

#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
#nsBaseUrl
#nsRevocationUrl
#nsRenewalUrl
#nsCaPolicyUrl
#nsSslServerName

# This is required for TSA certificates.
# extendedKeyUsage = critical,timeStamping

[ v3_req ]

# Extensions to add to a certificate request

basicConstraints = CA:FALSE
keyUsage = nonRepudiation, digitalSignature, keyEncipherment

[ v3_ca ]


# Extensions for a typical CA


# PKIX recommendation.

subjectKeyIdentifier=hash

authorityKeyIdentifier=keyid:always,issuer

basicConstraints = critical,CA:true

# Key usage: this is typical for a CA certificate. However since it will
# prevent it being used as an test self-signed certificate it is best
# left out by default.
# keyUsage = cRLSign, keyCertSign

# Some might want this also
# nsCertType = sslCA, emailCA

# Include email address in subject alt name: another PKIX recommendation
# subjectAltName=email:copy
# Copy issuer details
# issuerAltName=issuer:copy

# DER hex encoding of an extension: beware experts only!
# obj=DER:02:03
# Where 'obj' is a standard or added object
# You can even override a supported extension:
# basicConstraints= critical, DER:30:03:01:01:FF

[ crl_ext ]

# CRL extensions.
# Only issuerAltName and authorityKeyIdentifier make any sense in a CRL.

# issuerAltName=issuer:copy
authorityKeyIdentifier=keyid:always

[ proxy_cert_ext ]
# These extensions should be added when creating a proxy certificate

# This goes against PKIX guidelines but some CAs do it and some software
# requires this to avoid interpreting an end user certificate as a CA.

basicConstraints=CA:FALSE

# Here are some examples of the usage of nsCertType. If it is omitted
# the certificate can be used for anything *except* object signing.

# This is OK for an SSL server.
# nsCertType			= server

# For an object signing certificate this would be used.
# nsCertType = objsign

# For normal client use this is typical
# nsCertType = client, email

# and for everything including object signing:
# nsCertType = client, email, objsign

# This is typical in keyUsage for a client certificate.
# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

# This will be displayed in Netscape's comment listbox.
nsComment			= 'OpenSSL Generated Certificate'

# PKIX recommendations harmless if included in all certificates.
subjectKeyIdentifier=hash
authorityKeyIdentifier=keyid,issuer

# This stuff is for subjectAltName and issuerAltname.
# Import the email address.
# subjectAltName=email:copy
# An alternative to produce certificates that aren't
# deprecated according to PKIX.
# subjectAltName=email:move

# Copy subject details
# issuerAltName=issuer:copy

#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
#nsBaseUrl
#nsRevocationUrl
#nsRenewalUrl
#nsCaPolicyUrl
#nsSslServerName

# This really needs to be in place for it to be a proxy certificate.
proxyCertInfo=critical,language:id-ppl-anyLanguage,pathlen:3,policy:foo

####################################################################
[ tsa ]

default_tsa = tsa_config1	# the default TSA section

[ tsa_config1 ]

# These are used by the TSA reply generation only.
dir		= ./demoCA		# TSA root directory
serial		= $dir/tsaserial	# The current serial number (mandatory)
crypto_device	= builtin		# OpenSSL engine to use for signing
signer_cert	= $dir/tsacert.pem 	# The TSA signing certificate
					# (optional)
certs		= $dir/cacert.pem	# Certificate chain to include in reply
					# (optional)
signer_key	= $dir/private/tsakey.pem # The TSA private key (optional)
signer_digest  = sha256			# Signing digest to use. (Optional)
default_policy	= tsa_policy1		# Policy if request did not specify it
					# (optional)
other_policies	= tsa_policy2, tsa_policy3	# acceptable policies (optional)
digests     = sha1, sha256, sha384, sha512  # Acceptable message digests (mandatory)
accuracy	= secs:1, millisecs:500, microsecs:100	# (optional)
clock_precision_digits  = 0	# number of digits after dot. (optional)
ordering		= yes	# Is ordering defined for timestamps?
				# (optional, default: no)
tsa_name		= yes	# Must the TSA name be included in the reply?
				# (optional, default: no)
ess_cert_id_chain	= no	# Must the ESS cert id chain be included?
				# (optional, default: no)
ess_cert_id_alg		= sha1	# algorithm to compute certificate
				# identifier (optional, default: sha1)




	" > /etc/ssl/$myAC/openssl.cnf

	sleep 1
	echo -e "Generando la clave privada y publica de la Autoridad Certificadora..."
	read -p "Frase secreta: " pass
openssl req -x509 -newkey rsa:4096 -keyout /etc/ssl/$myAC/Claves$myAC.pem -days 3650 -out /etc/ssl/$myAC/Certificado$myAC.pem -passout pass:$pass -config /etc/ssl/$myAC/openssl.cnf
openssl req -outform DER -new -x509 -key /etc/ssl/$myAC/Claves$myAC.pem -out /etc/ssl/$myAC/PublicKey$myAC.pem -days 30000 -config /etc/ssl/$myAC/openssl.cnf
openssl x509 -inform DER -in /etc/ssl/$myAC/PublicKey$myAC.pem -pubkey -noout > /etc/ssl/$myAC/PublicKeySinDatosCert$myAC.pem
if [ $? -ne 0 ]
then
	echo -e "Error: Ha ocurrido un error en la generacion de las claves"a
else
	echo -e "Claves generadas exitosamente, listando /etc/ssl/$myAC..."
	ls -l /etc/ssl/$myAC/
fi
}





gen_server() {

		
		echo -e "

		########################################################################################################

		################# Generacion Claves publicas y privadas para el servidor https #########################

		########################################################################################################

		"
		read -p "Nombre directorio ssl Servidor http ej: guadalpenaWEB: " myweb
		mkdir /etc/ssl/$myweb
		read -p "Pais ej: ES: " pais
		read -p "Provincia: " provincia
		read -p "Localidad: " localidad
		read -p "Nombre organizacion ej: Autoridad Certificadora Sierra de Cadiz: " norg
		read -p  "Nombre de la unidad organizativa ej: Dpto. De Criptografia: " uorg
		read -p "CommonName: ej: www.web1.com: " commonam
		read -p "E-mail: " email
		echo -e "

	# OpenSSL example configuration file.
	# This is mostly being used for generation of certificate requests.
	#

	# Note that you can include other files from the main configuration
	# file using the .include directive.
	#.include filename

	# This definition stops the following lines choking if HOME isn't
	# defined.
	HOME			= .

	# Extra OBJECT IDENTIFIER info:
	#oid_file		= $ENV::HOME/.oid
	oid_section		= new_oids

	# To use this configuration file with the '-extfile' option of the
	# 'openssl x509' utility, name here the section containing the
	# X.509v3 extensions to use:
	# extensions		=
	# (Alternatively, use a configuration file that has only
	# X.509v3 extensions in its main [= default] section.)

	[ new_oids ]

	# We can add new OIDs in here for use by 'ca', 'req' and 'ts'.
	# Add a simple OID like this:
	# testoid1=1.2.3.4
	# Or use config file substitution like this:
	# testoid2=${testoid1}.5.6

	# Policies used by the TSA examples.
	tsa_policy1 = 1.2.3.4.1
	tsa_policy2 = 1.2.3.4.5.6
	tsa_policy3 = 1.2.3.4.5.7

	####################################################################
	[ ca ]
	default_ca	= CA_default		# The default ca section

	####################################################################
	[ CA_default ]

	dir		= /etc/ssl/$myweb	# Where everything is kept
	certs		= $dir/certs		# Where the issued certs are kept
	crl_dir		= $dir/crl		# Where the issued crl are kept
	database	= $dir/index.txt	# database index file.
	#unique_subject	= no			# Set to 'no' to allow creation of
						# several certs with same subject.
	new_certs_dir	= $dir/newcerts		# default place for new certs.

	certificate	= $dir/cacert.pem 	# The CA certificate
	serial		= $dir/serial 		# The current serial number
	crlnumber	= $dir/crlnumber	# the current crl number
						# must be commented out to leave a V1 CRL
	crl		= $dir/crl.pem 		# The current CRL
	private_key	= $dir/private/cakey.pem# The private key

	x509_extensions	= usr_cert		# The extensions to add to the cert

	# Comment out the following two lines for the 'traditional'
	# (and highly broken) format.
	name_opt 	= ca_default		# Subject Name options
	cert_opt 	= ca_default		# Certificate field options

	# Extension copying option: use with caution.
	# copy_extensions = copy

	# Extensions to add to a CRL. Note: Netscape communicator chokes on V2 CRLs
	# so this is commented out by default to leave a V1 CRL.
	# crlnumber must also be commented out to leave a V1 CRL.
	# crl_extensions	= crl_ext

	default_days	= 365			# how long to certify for
	default_crl_days= 30			# how long before next CRL
	default_md	= default		# use public key default MD
	preserve	= no			# keep passed DN ordering

	# A few difference way of specifying how similar the request should look
	# For type CA, the listed attributes must be the same, and the optional
	# and supplied fields are just that :-)
	policy		= policy_match

	# For the CA policy
	[ policy_match ]
	countryName		= match
	stateOrProvinceName	= match
	organizationName	= match
	organizationalUnitName	= optional
	commonName		= supplied
	emailAddress		= optional

	# For the 'anything' policy
	# At this point in time, you must list all acceptable 'object'
	# types.
	[ policy_anything ]
	countryName		= optional
	stateOrProvinceName	= optional
	localityName		= optional
	organizationName	= optional
	organizationalUnitName	= optional
	commonName		= supplied
	emailAddress		= optional

	####################################################################
	[ req ]
	default_bits		= 2048
	default_keyfile 	= privkey.pem
	distinguished_name	= req_distinguished_name
	attributes		= req_attributes
	x509_extensions	= v3_ca	# The extensions to add to the self signed cert

	# Passwords for private keys if not present they will be prompted for
	# input_password = secret
	# output_password = secret

	# This sets a mask for permitted string types. There are several options.
	# default: PrintableString, T61String, BMPString.
	# pkix	 : PrintableString, BMPString (PKIX recommendation before 2004)
	# utf8only: only UTF8Strings (PKIX recommendation after 2004).
	# nombstr : PrintableString, T61String (no BMPStrings or UTF8Strings).
	# MASK:XXXX a literal mask value.
	# WARNING: ancient versions of Netscape crash on BMPStrings or UTF8Strings.
	string_mask = utf8only

	# req_extensions = v3_req # The extensions to add to a certificate request

	[ req_distinguished_name ]
	countryName			= Country Name (2 letter code)
	countryName_default		= $pais
	countryName_min			= 2
	countryName_max			= 2

	stateOrProvinceName		= State or Province Name (full name)
	stateOrProvinceName_default	= $provincia

	localityName			= Locality Name (eg, city)
	localityName_default	= $localidad
	0.organizationName		= Organization Name (eg, company)
	0.organizationName_default	= $norg

	# we can do this but it is not needed normally :-)
	#1.organizationName		= Second Organization Name (eg, company)
	#1.organizationName_default	= World Wide Web Pty Ltd

	organizationalUnitName		= Organizational Unit Name (eg, section)
	organizationalUnitName_default	= $uorg

	commonName			= Common Name (e.g. server FQDN or YOUR name)
	commonName_default 	=	$commonam
	commonName_max			= 64

	emailAddress			= Email Address
	emailAddress_default 	= $email
	emailAddress_max		= 64

	# SET-ex3			= SET extension number 3

	[ req_attributes ]
	challengePassword		= A challenge password
	challengePassword_min		= 4
	challengePassword_max		= 20

	unstructuredName		= An optional company name

	[ usr_cert ]

	# These extensions are added when 'ca' signs a request.

	# This goes against PKIX guidelines but some CAs do it and some software
	# requires this to avoid interpreting an end user certificate as a CA.

	basicConstraints=CA:FALSE

	# Here are some examples of the usage of nsCertType. If it is omitted
	# the certificate can be used for anything *except* object signing.

	# This is OK for an SSL server.
	# nsCertType			= server

	# For an object signing certificate this would be used.
	# nsCertType = objsign

	# For normal client use this is typical
	# nsCertType = client, email

	# and for everything including object signing:
	# nsCertType = client, email, objsign

	# This is typical in keyUsage for a client certificate.
	# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	# This will be displayed in Netscape's comment listbox.
	nsComment			= 'OpenSSL Generated Certificate'

	# PKIX recommendations harmless if included in all certificates.
	subjectKeyIdentifier=hash
	authorityKeyIdentifier=keyid,issuer

	# This stuff is for subjectAltName and issuerAltname.
	# Import the email address.
	# subjectAltName=email:copy
	# An alternative to produce certificates that aren't
	# deprecated according to PKIX.
	# subjectAltName=email:move

	# Copy subject details
	# issuerAltName=issuer:copy

	#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
	#nsBaseUrl
	#nsRevocationUrl
	#nsRenewalUrl
	#nsCaPolicyUrl
	#nsSslServerName

	# This is required for TSA certificates.
	# extendedKeyUsage = critical,timeStamping

	[ v3_req ]

	# Extensions to add to a certificate request

	basicConstraints = CA:FALSE
	keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	[ v3_ca ]


	# Extensions for a typical CA


	# PKIX recommendation.

	subjectKeyIdentifier=hash

	authorityKeyIdentifier=keyid:always,issuer

	basicConstraints = critical,CA:true

	# Key usage: this is typical for a CA certificate. However since it will
	# prevent it being used as an test self-signed certificate it is best
	# left out by default.
	# keyUsage = cRLSign, keyCertSign

	# Some might want this also
	# nsCertType = sslCA, emailCA

	# Include email address in subject alt name: another PKIX recommendation
	# subjectAltName=email:copy
	# Copy issuer details
	# issuerAltName=issuer:copy

	# DER hex encoding of an extension: beware experts only!
	# obj=DER:02:03
	# Where 'obj' is a standard or added object
	# You can even override a supported extension:
	# basicConstraints= critical, DER:30:03:01:01:FF

	[ crl_ext ]

	# CRL extensions.
	# Only issuerAltName and authorityKeyIdentifier make any sense in a CRL.

	# issuerAltName=issuer:copy
	authorityKeyIdentifier=keyid:always

	[ proxy_cert_ext ]
	# These extensions should be added when creating a proxy certificate

	# This goes against PKIX guidelines but some CAs do it and some software
	# requires this to avoid interpreting an end user certificate as a CA.

	basicConstraints=CA:FALSE

	# Here are some examples of the usage of nsCertType. If it is omitted
	# the certificate can be used for anything *except* object signing.

	# This is OK for an SSL server.
	# nsCertType			= server

	# For an object signing certificate this would be used.
	# nsCertType = objsign

	# For normal client use this is typical
	# nsCertType = client, email

	# and for everything including object signing:
	# nsCertType = client, email, objsign

	# This is typical in keyUsage for a client certificate.
	# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	# This will be displayed in Netscape's comment listbox.
	nsComment			= 'OpenSSL Generated Certificate'

	# PKIX recommendations harmless if included in all certificates.
	subjectKeyIdentifier=hash
	authorityKeyIdentifier=keyid,issuer

	# This stuff is for subjectAltName and issuerAltname.
	# Import the email address.
	# subjectAltName=email:copy
	# An alternative to produce certificates that aren't
	# deprecated according to PKIX.
	# subjectAltName=email:move

	# Copy subject details
	# issuerAltName=issuer:copy

	#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
	#nsBaseUrl
	#nsRevocationUrl
	#nsRenewalUrl
	#nsCaPolicyUrl
	#nsSslServerName

	# This really needs to be in place for it to be a proxy certificate.
	proxyCertInfo=critical,language:id-ppl-anyLanguage,pathlen:3,policy:foo

	####################################################################
	[ tsa ]

	default_tsa = tsa_config1	# the default TSA section

	[ tsa_config1 ]

	# These are used by the TSA reply generation only.
	dir		= ./demoCA		# TSA root directory
	serial		= $dir/tsaserial	# The current serial number (mandatory)
	crypto_device	= builtin		# OpenSSL engine to use for signing
	signer_cert	= $dir/tsacert.pem 	# The TSA signing certificate
						# (optional)
	certs		= $dir/cacert.pem	# Certificate chain to include in reply
						# (optional)
	signer_key	= $dir/private/tsakey.pem # The TSA private key (optional)
	signer_digest  = sha256			# Signing digest to use. (Optional)
	default_policy	= tsa_policy1		# Policy if request did not specify it
						# (optional)
	other_policies	= tsa_policy2, tsa_policy3	# acceptable policies (optional)
	digests     = sha1, sha256, sha384, sha512  # Acceptable message digests (mandatory)
	accuracy	= secs:1, millisecs:500, microsecs:100	# (optional)
	clock_precision_digits  = 0	# number of digits after dot. (optional)
	ordering		= yes	# Is ordering defined for timestamps?
					# (optional, default: no)
	tsa_name		= yes	# Must the TSA name be included in the reply?
					# (optional, default: no)
	ess_cert_id_chain	= no	# Must the ESS cert id chain be included?
					# (optional, default: no)
	ess_cert_id_alg		= sha1	# algorithm to compute certificate
					# identifier (optional, default: sha1)




		" > /etc/ssl/$myweb/openssl.cnf

				read -p "Frase secreta: " pass
				

				OPENSSL_CONF=/etc/ssl/$myweb/openssl.cnf openssl genrsa -des3 -out /etc/ssl/$myweb/ClavesCertificadoServidor$myweb.pem -passout pass:$pass 4096 

				openssl req -outform DER -new -x509 -key /etc/ssl/$myweb/ClavesCertificadoServidor$myweb.pem -out /etc/ssl/$myweb/PublicKeyServer$myweb.pem -days 30000 -config /etc/ssl/$myweb/openssl.cnf
				openssl x509 -inform DER -in /etc/ssl/$myweb/PublicKeyServer$myweb.pem -pubkey -noout > /etc/ssl/$myweb/PublicKeyServer$mywebSinDatosCert.pem
				if [ $? -ne 0 ]
				then
					echo -e "Error: Ha ocurrido un error en la generacion de las claves"a
				else
					echo -e "Claves generadas exitosamente, listando /etc/ssl/$myweb..."
					ls -l /etc/ssl/$myweb/
					echo -e "Generando solicitud de firma....."
					openssl req -new -key /etc/ssl/$myweb/ClavesCertificadoServidor$myweb.pem -passin pass:$pass -out /etc/ssl/$myweb/SolicitudCertificadoServidor$myweb.pem -config /etc/ssl/$myweb/openssl.cnf
					ls -l /etc/ssl/$myweb/
				fi

	}

	
		



sign_key() {

	read -p "Nombre directorio ssl Autoridad Certificadora ej: guadalpenaAC: " myAC

	 echo -e "¿Quieres firmar un certificado servidor http o de usuario/cliente?\nA)Certificado Servidor http\nB)Certificado Usuario/Cliente\n"

	 read -p "Opcion: " copt 
		
		case $copt in
			[aA])
					read -p "Nombre directorio ssl Servidor http ej: guadalpenaWEB: " myweb
					echo -e "

					basicConstraints = critical,CA:FALSE
					extendedKeyUsage = serverAuth

					" > /etc/ssl/$myAC/CertServerConf$myAC

					openssl x509 -CA /etc/ssl/$myAC/Certificado$myAC.pem -CAkey /etc/ssl/$myAC/Claves$myAC.pem -req -in /etc/ssl/$myweb/SolicitudCertificadoServidor$myweb.pem -days 3650 -extfile /etc/ssl/$myAC/CertServerConf$myAC -sha256 -CAcreateserial -out /etc/ssl/$myweb/CertificadoServidor$myweb.pem
					if [ $? -eq 0 ]
					then
							echo -e "Firma realizada con exito..."
							chmod 755 -R /etc/ssl/$myweb
					else
							echo -e "Error: Ha ocurrido un problema con la firma..."
					fi ;;
			[bB])
				
					read -p "Nombre directorio ssl Usuario ej: christianDOCS: " myssldocs
					read -p "CommonName: ej: Christian " commonam
					read -p "Passphrase: " pass
					echo -e "

					basicConstraints = critical,CA:FALSE
					extendedKeyUsage = clientAuth

					" > /etc/ssl/$myAC/CertClientConf$myAC

					openssl x509 -CA /etc/ssl/$myAC/Certificado$myAC.pem -CAkey /etc/ssl/$myAC/Claves$myAC.pem -req -in /etc/ssl/$myssldocs/SolicitudCertificadoCliente$commonam.pem -days 3650 -extfile /etc/ssl/$myAC/CertClientConf$myAC -sha256 -CAcreateserial -out /etc/ssl/$myssldocs/CertificadoCliente$commonam.pem
					echo -e "Iniciando conversion a pkcs12..."
					openssl pkcs12 -export -in /etc/ssl/$myssldocs/CertificadoCliente$commonam.pem -inkey /etc/ssl/$myssldocs/ClavesCertificadoCliente$commonam.pem -certfile /etc/ssl/$myAC/Certificado$myAC.pem -out /etc/ssl/$myssldocs/CertificadoCliente$commonam.p12 -passin pass:$pass -passout pass:$pass
					echo -e "Copia y pega esto en tu servidor apache: \n

						SSLCACertificateFile /etc/ssl/$myAC/Certificado$myAC.pem
						SSLVerifyClient require
					"
					if [ $? -eq 0 ]
					then
							echo -e "Firma realizada con exito..."
							chmod 755 -R /etc/ssl/$myssldocs
					else
							echo -e "Error: Ha ocurrido un problema con la firma..."
					fi ;;
	
		esac

	



}


rm_pass() {

	read -p "Nombre directorio ssl Servidor http ej: guadalpenaWEB:" myweb
	read -p "Frase Secreta: " pass
	openssl rsa -in /etc/ssl/$myweb/ClavesCertificadoServidor$myweb.pem -out /etc/ssl/$myweb/ClaveCertificadoServidor_$mywebSinPass.pem
	if [ $? -eq 0 ]
	then
		echo -e "Certificado sin passphrase generado correctamente..."
		ls -l /etc/ssl/$myweb
		echo -e "Copia y pega este codigo en el .conf de tu web: \n\tServerSignature On\n\tSSLEngine On\n\tSSLCertificateFile /etc/ssl/$myweb/CertificadoServidor$myweb.pem\n\tSSLCertificateKeyFile /etc/ssl/$myweb/ClaveCertificadoServidor_$mywebSinPass.pem"	

	else
		echo -e "Error: Ha ocurrido un problema generando las claves sin passphrase"
	fi
	

}

gen_client() {
echo -e "

		#################################################################################

		################# Generacion Certificado Usuario/Cliente ########################

		#################################################################################

		"
		read -p "Nombre directorio ssl cliente: ej: christianDOCS " myssldocs
		mkdir /etc/ssl/$myssldocs
		read -p "Pais ej: ES: " pais
		read -p "Provincia: " provincia
		read -p "Localidad: " localidad
		read -p "Nombre organizacion ej: I.E.S Guadalpeña: " norg
		read -p  "Nombre Completo del cliente ej: Christian Carballo Ibañez: " uorg
		read -p "CommonName: ej: Christian " commonam
		read -p "E-mail: " email
		echo -e "

	# OpenSSL example configuration file.
	# This is mostly being used for generation of certificate requests.
	#

	# Note that you can include other files from the main configuration
	# file using the .include directive.
	#.include filename

	# This definition stops the following lines choking if HOME isn't
	# defined.
	HOME			= .

	# Extra OBJECT IDENTIFIER info:
	#oid_file		= $ENV::HOME/.oid
	oid_section		= new_oids

	# To use this configuration file with the '-extfile' option of the
	# 'openssl x509' utility, name here the section containing the
	# X.509v3 extensions to use:
	# extensions		=
	# (Alternatively, use a configuration file that has only
	# X.509v3 extensions in its main [= default] section.)

	[ new_oids ]

	# We can add new OIDs in here for use by 'ca', 'req' and 'ts'.
	# Add a simple OID like this:
	# testoid1=1.2.3.4
	# Or use config file substitution like this:
	# testoid2=${testoid1}.5.6

	# Policies used by the TSA examples.
	tsa_policy1 = 1.2.3.4.1
	tsa_policy2 = 1.2.3.4.5.6
	tsa_policy3 = 1.2.3.4.5.7

	####################################################################
	[ ca ]
	default_ca	= CA_default		# The default ca section

	####################################################################
	[ CA_default ]

	dir		= /etc/ssl/$myweb	# Where everything is kept
	certs		= $dir/certs		# Where the issued certs are kept
	crl_dir		= $dir/crl		# Where the issued crl are kept
	database	= $dir/index.txt	# database index file.
	#unique_subject	= no			# Set to 'no' to allow creation of
						# several certs with same subject.
	new_certs_dir	= $dir/newcerts		# default place for new certs.

	certificate	= $dir/cacert.pem 	# The CA certificate
	serial		= $dir/serial 		# The current serial number
	crlnumber	= $dir/crlnumber	# the current crl number
						# must be commented out to leave a V1 CRL
	crl		= $dir/crl.pem 		# The current CRL
	private_key	= $dir/private/cakey.pem# The private key

	x509_extensions	= usr_cert		# The extensions to add to the cert

	# Comment out the following two lines for the 'traditional'
	# (and highly broken) format.
	name_opt 	= ca_default		# Subject Name options
	cert_opt 	= ca_default		# Certificate field options

	# Extension copying option: use with caution.
	# copy_extensions = copy

	# Extensions to add to a CRL. Note: Netscape communicator chokes on V2 CRLs
	# so this is commented out by default to leave a V1 CRL.
	# crlnumber must also be commented out to leave a V1 CRL.
	# crl_extensions	= crl_ext

	default_days	= 365			# how long to certify for
	default_crl_days= 30			# how long before next CRL
	default_md	= default		# use public key default MD
	preserve	= no			# keep passed DN ordering

	# A few difference way of specifying how similar the request should look
	# For type CA, the listed attributes must be the same, and the optional
	# and supplied fields are just that :-)
	policy		= policy_match

	# For the CA policy
	[ policy_match ]
	countryName		= match
	stateOrProvinceName	= match
	organizationName	= match
	organizationalUnitName	= optional
	commonName		= supplied
	emailAddress		= optional

	# For the 'anything' policy
	# At this point in time, you must list all acceptable 'object'
	# types.
	[ policy_anything ]
	countryName		= optional
	stateOrProvinceName	= optional
	localityName		= optional
	organizationName	= optional
	organizationalUnitName	= optional
	commonName		= supplied
	emailAddress		= optional

	####################################################################
	[ req ]
	default_bits		= 2048
	default_keyfile 	= privkey.pem
	distinguished_name	= req_distinguished_name
	attributes		= req_attributes
	x509_extensions	= v3_ca	# The extensions to add to the self signed cert

	# Passwords for private keys if not present they will be prompted for
	# input_password = secret
	# output_password = secret

	# This sets a mask for permitted string types. There are several options.
	# default: PrintableString, T61String, BMPString.
	# pkix	 : PrintableString, BMPString (PKIX recommendation before 2004)
	# utf8only: only UTF8Strings (PKIX recommendation after 2004).
	# nombstr : PrintableString, T61String (no BMPStrings or UTF8Strings).
	# MASK:XXXX a literal mask value.
	# WARNING: ancient versions of Netscape crash on BMPStrings or UTF8Strings.
	string_mask = utf8only

	# req_extensions = v3_req # The extensions to add to a certificate request

	[ req_distinguished_name ]
	countryName			= Country Name (2 letter code)
	countryName_default		= $pais
	countryName_min			= 2
	countryName_max			= 2

	stateOrProvinceName		= State or Province Name (full name)
	stateOrProvinceName_default	= $provincia

	localityName			= Locality Name (eg, city)
	localityName_default	= $localidad
	0.organizationName		= Organization Name (eg, company)
	0.organizationName_default	= $norg

	# we can do this but it is not needed normally :-)
	#1.organizationName		= Second Organization Name (eg, company)
	#1.organizationName_default	= World Wide Web Pty Ltd

	organizationalUnitName		= Organizational Unit Name (eg, section)
	organizationalUnitName_default	= $uorg

	commonName			= Common Name (e.g. server FQDN or YOUR name)
	commonName_default 	=	$commonam
	commonName_max			= 64

	emailAddress			= Email Address
	emailAddress_default 	= $email
	emailAddress_max		= 64

	# SET-ex3			= SET extension number 3

	[ req_attributes ]
	challengePassword		= A challenge password
	challengePassword_min		= 4
	challengePassword_max		= 20

	unstructuredName		= An optional company name

	[ usr_cert ]

	# These extensions are added when 'ca' signs a request.

	# This goes against PKIX guidelines but some CAs do it and some software
	# requires this to avoid interpreting an end user certificate as a CA.

	basicConstraints=CA:FALSE

	# Here are some examples of the usage of nsCertType. If it is omitted
	# the certificate can be used for anything *except* object signing.

	# This is OK for an SSL server.
	# nsCertType			= server

	# For an object signing certificate this would be used.
	# nsCertType = objsign

	# For normal client use this is typical
	# nsCertType = client, email

	# and for everything including object signing:
	# nsCertType = client, email, objsign

	# This is typical in keyUsage for a client certificate.
	# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	# This will be displayed in Netscape's comment listbox.
	nsComment			= 'OpenSSL Generated Certificate'

	# PKIX recommendations harmless if included in all certificates.
	subjectKeyIdentifier=hash
	authorityKeyIdentifier=keyid,issuer

	# This stuff is for subjectAltName and issuerAltname.
	# Import the email address.
	# subjectAltName=email:copy
	# An alternative to produce certificates that aren't
	# deprecated according to PKIX.
	# subjectAltName=email:move

	# Copy subject details
	# issuerAltName=issuer:copy

	#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
	#nsBaseUrl
	#nsRevocationUrl
	#nsRenewalUrl
	#nsCaPolicyUrl
	#nsSslServerName

	# This is required for TSA certificates.
	# extendedKeyUsage = critical,timeStamping

	[ v3_req ]

	# Extensions to add to a certificate request

	basicConstraints = CA:FALSE
	keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	[ v3_ca ]


	# Extensions for a typical CA


	# PKIX recommendation.

	subjectKeyIdentifier=hash

	authorityKeyIdentifier=keyid:always,issuer

	basicConstraints = critical,CA:true

	# Key usage: this is typical for a CA certificate. However since it will
	# prevent it being used as an test self-signed certificate it is best
	# left out by default.
	# keyUsage = cRLSign, keyCertSign

	# Some might want this also
	# nsCertType = sslCA, emailCA

	# Include email address in subject alt name: another PKIX recommendation
	# subjectAltName=email:copy
	# Copy issuer details
	# issuerAltName=issuer:copy

	# DER hex encoding of an extension: beware experts only!
	# obj=DER:02:03
	# Where 'obj' is a standard or added object
	# You can even override a supported extension:
	# basicConstraints= critical, DER:30:03:01:01:FF

	[ crl_ext ]

	# CRL extensions.
	# Only issuerAltName and authorityKeyIdentifier make any sense in a CRL.

	# issuerAltName=issuer:copy
	authorityKeyIdentifier=keyid:always

	[ proxy_cert_ext ]
	# These extensions should be added when creating a proxy certificate

	# This goes against PKIX guidelines but some CAs do it and some software
	# requires this to avoid interpreting an end user certificate as a CA.

	basicConstraints=CA:FALSE

	# Here are some examples of the usage of nsCertType. If it is omitted
	# the certificate can be used for anything *except* object signing.

	# This is OK for an SSL server.
	# nsCertType			= server

	# For an object signing certificate this would be used.
	# nsCertType = objsign

	# For normal client use this is typical
	# nsCertType = client, email

	# and for everything including object signing:
	# nsCertType = client, email, objsign

	# This is typical in keyUsage for a client certificate.
	# keyUsage = nonRepudiation, digitalSignature, keyEncipherment

	# This will be displayed in Netscape's comment listbox.
	nsComment			= 'OpenSSL Generated Certificate'

	# PKIX recommendations harmless if included in all certificates.
	subjectKeyIdentifier=hash
	authorityKeyIdentifier=keyid,issuer

	# This stuff is for subjectAltName and issuerAltname.
	# Import the email address.
	# subjectAltName=email:copy
	# An alternative to produce certificates that aren't
	# deprecated according to PKIX.
	# subjectAltName=email:move

	# Copy subject details
	# issuerAltName=issuer:copy

	#nsCaRevocationUrl		= http://www.domain.dom/ca-crl.pem
	#nsBaseUrl
	#nsRevocationUrl
	#nsRenewalUrl
	#nsCaPolicyUrl
	#nsSslServerName

	# This really needs to be in place for it to be a proxy certificate.
	proxyCertInfo=critical,language:id-ppl-anyLanguage,pathlen:3,policy:foo

	####################################################################
	[ tsa ]

	default_tsa = tsa_config1	# the default TSA section

	[ tsa_config1 ]

	# These are used by the TSA reply generation only.
	dir		= ./demoCA		# TSA root directory
	serial		= $dir/tsaserial	# The current serial number (mandatory)
	crypto_device	= builtin		# OpenSSL engine to use for signing
	signer_cert	= $dir/tsacert.pem 	# The TSA signing certificate
						# (optional)
	certs		= $dir/cacert.pem	# Certificate chain to include in reply
						# (optional)
	signer_key	= $dir/private/tsakey.pem # The TSA private key (optional)
	signer_digest  = sha256			# Signing digest to use. (Optional)
	default_policy	= tsa_policy1		# Policy if request did not specify it
						# (optional)
	other_policies	= tsa_policy2, tsa_policy3	# acceptable policies (optional)
	digests     = sha1, sha256, sha384, sha512  # Acceptable message digests (mandatory)
	accuracy	= secs:1, millisecs:500, microsecs:100	# (optional)
	clock_precision_digits  = 0	# number of digits after dot. (optional)
	ordering		= yes	# Is ordering defined for timestamps?
					# (optional, default: no)
	tsa_name		= yes	# Must the TSA name be included in the reply?
					# (optional, default: no)
	ess_cert_id_chain	= no	# Must the ESS cert id chain be included?
					# (optional, default: no)
	ess_cert_id_alg		= sha1	# algorithm to compute certificate
					# identifier (optional, default: sha1)




		" > /etc/ssl/$myssldocs/openssl.cnf


	sleep 1
	echo -e "Generando claves usuario/cliente..."
	read -p "Frase secreta: " pass
	OPENSSL_CONF=/etc/ssl/$myssldocs/openssl.cnf openssl genrsa -des3 -out /etc/ssl/$myssldocs/ClavesCertificadoCliente$commonam.pem -passout pass:$pass 4096
	if [ $? -eq 0 ]
	then
		echo -e "Generando clave publica..."
		openssl req -outform DER -new -x509 -key /etc/ssl/$myssldocs/ClavesCertificadoCliente$commonam.pem -out /etc/ssl/$myssldocs/PublicKeyCliente$commonam.pem -days 30000 -config /etc/ssl/$myssldocs/openssl.cnf
		openssl x509 -inform DER -in /etc/ssl/$myssldocs/PublicKeyCliente$commonam.pem -pubkey -noout > /etc/ssl/$myssldocs/PublicKeyCliente$commonamSinDatosCert.pem 
		if [ $? -eq 0 ]
		then
			echo -e "Claves publicas generadas correctamente..."
			ls -l /etc/ssl/$myssldocs/
			echo -e "\nGenerando solicitud de certificado digital...\n
			Coloque challenge password (se pone la misma: $pass) y el company name (se suele poner lo mismo $commonam\n"
			openssl req -new -key /etc/ssl/$myssldocs/ClavesCertificadoCliente$commonam.pem -passin pass:$pass -out /etc/ssl/$myssldocs/SolicitudCertificadoCliente$commonam.pem -config /etc/ssl/$myssldocs/openssl.cnf

		else
			echo -e "Error: Ha ocurrido un error en la generación de claves publicas"
		fi
	else
		echo -e "Error: Ha ocurrido un error en la generación de claves"
	fi


}


if [ $UID -eq 0 ]
then
	a2enmod ssl &> /dev/null
	opt=0

		while [ $opt -lt 6 ]
		do
			echo -e "\n###################################\n########## Admin SSL ##############\n###################################\n"

			echo -e "1. Generar Autoridad Certificadora\n2. Generar Certificado de servidor http\n3. Firmar certificado http o cliente\n4. Evitar que apache pida passphrase\n5. Generar certificado de usuario/cliente\n6. Salir\n"
			read -p "admin-ssl@administration => " opt
			case $opt in
				1)
					gen_ac;;
				2)
					gen_server;;
				3)
					sign_key;;

				4)
					rm_pass;;
				5) 
					gen_client;;
				6)
					exit;;
				*)
					echo -e "Error: Opcion Invalida"
					opt=0
					;;
			esac
		done	

else

	echo -e "Error: Debes de ser usuario root"

fi
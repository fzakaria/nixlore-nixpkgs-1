From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking bug: Update google Python libraries
Date: Fri, 16 May 2025 18:21:06 +0000
Message-ID: <407693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407693
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following Google python libraries need reviewing, and possible updating, for Python 3.13.

Repology: https://repology.org/projects/?search=python%3Agoogle&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=&outdated=on

## Up to date and maintained

certbot-dns-google
google-ai-generativelanguage
google-api-python-client
google-auth
google-auth-httplib2
google-auth-oauthlib
google-crc32c
google-genai
google-generativeai
google-geo-type
google-i18n-address
google-maps-routing
google-nest-sdm
google-pasta
google-re2
google-resumable-media
googleapis-common-protos
googletrans
pydata-google-auth
python-google-drive-api
python-google-nest

## Has PR

cirq-google #407718
googlemaps #409959
google-cloud-bigquery #409528
google-cloud-bigquery-storage (in #409528)
google-cloud-datacatalog #409579
google-cloud-iam #409586
google-cloud-kms #409933
google-cloud-netapp #409951
google-cloud-testutil #409941
google-genai #409928
google-photos-library-api #407800
google-search-results #409919
grpc-google-iam-v1 (https://github.com/NixOS/nixpkgs/pull/408336)

django-google-analytics-app #409963 cleanup only

## Requires cython support for Python 3.13

llama-index-embeddings-google
llama-index-vector-stores-google

## Candidates for refactoring

* google-cloud-* 
  * __no more from repology search__

## To be evaluated

~~google-api-core~~
~~google~~
~~keyrings-google-artifactregistry-auth~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407693

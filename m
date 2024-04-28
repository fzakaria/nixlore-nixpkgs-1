From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Sun, 28 Apr 2024 08:28:23 +0000
Message-ID: <304497.c2081390259@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#issuecomment-2081390259
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the attribute that had a hash mismatch is `lemminx.fetchMavenDeps`, and `dbeaver.fetchedMavenDeps` and `jd-cli.fetchedMavenDeps` both completely failed to build.

The complete list of attributes I checked is:

```
dbeaver
ns-usbloader
tabula-java
digital
gephi
bytecode-viewer
ktfmt
lemminx
mariadb-connector-java
quark-goldleaf
schemaspy
global-platform-pro
java-language-server
scenebuilder
runelite
h2
keycloak.plugins.keycloak-metrics-spi
keycloak-restrict-client-auth
scim-for-keycloak
slipstream
jugglinglab
cryptomator
jd-cli
openrefine
certificate-ripper
s3proxy
forge-mtg
scim-keycloak-user-storage-spi
```

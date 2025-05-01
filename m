From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add previous long description back to cmctl long description
Date: Thu, 01 May 2025 18:24:58 +0000
Message-ID: <403384.patch.b7a480e827b4@nixpkgs.nixlore.dev>
In-Reply-To: <403384@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384/commits/b7a480e827b4743e79eb6c1b3814a3f3d7edb556
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/by-name/cm/cmctl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index ed2fb521c0bd..c1c7bdc16b41 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -50,6 +50,15 @@ buildGoModule rec {
     description = "Command line utility to interact with a cert-manager instalation on Kubernetes";
     mainProgram = "cmctl";
     longDescription = ''
+      cert-manager adds certificates and certificate issuers as resource types
+      in Kubernetes clusters, and simplifies the process of obtaining, renewing
+      and using those certificates.
+
+      It can issue certificates from a variety of supported sources, including
+      Let's Encrypt, HashiCorp Vault, and Venafi as well as private PKI, and it
+      ensures certificates remain valid and up to date, attempting to renew
+      certificates at an appropriate time before expiry.
+
       cmctl is a command line tool to help you manage cert-manager and its
       resources inside your Kubernetes cluster.
     '';

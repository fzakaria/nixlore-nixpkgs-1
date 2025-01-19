From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: 0-unstable-2024-02-24 -> 0-unstable-2024-11-11
Date: Sun, 19 Jan 2025 11:54:44 +0000
Message-ID: <374905.c2600827226@nixpkgs.nixlore.dev>
In-Reply-To: <374905@nixpkgs.nixlore.dev>
References: <374905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374905#issuecomment-2600827226
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT nixfmt complains about literally a single whitespace:

```console
± nix-shell -p nixfmt-rfc-style --run "nixfmt pkgs/by-name/ll/lldap-cli/package.nix" && git diff
diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
index 689e9cb2d9a0..71872a916407 100644
--- a/pkgs/by-name/ll/lldap-cli/package.nix
+++ b/pkgs/by-name/ll/lldap-cli/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
           gnugrep
           gnused
           jq
-          lldap  # Needed for lldap_set_password
+          lldap # Needed for lldap_set_password
           curl
         ]
       }

```

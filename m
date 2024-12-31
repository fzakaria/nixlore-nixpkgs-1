From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_ldap: src from GitHub, fix license, add changelog, finalAttrs
Date: Tue, 31 Dec 2024 09:27:44 +0000
Message-ID: <369276.rc1900010228@nixpkgs.nixlore.dev>
In-Reply-To: <369276.patch.e26e47eb81aa@nixpkgs.nixlore.dev>
References: <369276@nixpkgs.nixlore.dev> <369276.patch.e26e47eb81aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369276#discussion_r1900010228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_ldap/package.nix b/pkgs/by-name/pa/pam_ldap/package.nix
> @@ -1,18 +1,22 @@
> [...]
> -    url = "https://www.padl.com/download/pam_ldap-${version}.tar.gz";
> -    sha256 = "0lv4f7hc02jrd2l3gqxd247qq62z11sp3fafn8lgb8ymb7aj5zn8";
> +  src = fetchFromGitHub {
> +    owner = "PADL";
> +    repo = "pam_ldap";
> +    rev = "d1c2e08e4b023708648e2d720add19da6caf77d0";
> +    hash = "sha256-W0n01HqWZaEoVShXJyND3xGe+snClGm+GZRw7P4fX10=";
> +    # sha256 = "0lv4f7hc02jrd2l3gqxd247qq62z11sp3fafn8lgb8ymb7aj5zn8";

```suggestion
```

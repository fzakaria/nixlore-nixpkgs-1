From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 08 Nov 2023 16:25:25 +0000
Message-ID: <265783.rc1386893995@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1383763988@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1383763988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1386893995
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildNpmPackage' rec {
> +    pname = "bitwarden-directory-connector";
> +    version = "2023.10.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "bitwarden";
> +      repo = "directory-connector";
> +      rev = "b2bc45137013b258bffda2c2703715cb9f6e687f";

Ye, thankfully ye can lock it to a particular hash so it shouldnt be an issue.

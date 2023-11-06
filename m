From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 06 Nov 2023 19:44:08 +0000
Message-ID: <265783.rc1383880074@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1383763988@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1383763988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1383880074
X-GitHub-Login: FliegendeWurst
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

I didn't realize a hash was preferred, but I suppose it helps when upstream changes which commit the tag points to. Using a hash does make it slightly harder to review though.

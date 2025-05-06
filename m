From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particle-cli: init at 3.35.8
Date: Tue, 06 May 2025 14:50:09 +0000
Message-ID: <404510.rc2075651682@nixpkgs.nixlore.dev>
In-Reply-To: <404510.patch.f75249b4ae46@nixpkgs.nixlore.dev>
References: <404510@nixpkgs.nixlore.dev> <404510.patch.f75249b4ae46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404510#discussion_r2075651682
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/particle-cli/package.nix b/pkgs/by-name/pa/particle-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +buildNpmPackage rec {
> +  pname = "particle-cli";
> +  version = "3.35.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "particle-iot";
> +    repo = pname;

for more information about why this is requested:
- #277994

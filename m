From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: 0.3.0 -> 0.3.0 (fix commit)
Date: Wed, 03 Jan 2024 20:54:50 +0000
Message-ID: <278563.rc1440939243@nixpkgs.nixlore.dev>
In-Reply-To: <278563.patch.68a2ba106b98@nixpkgs.nixlore.dev>
References: <278563@nixpkgs.nixlore.dev> <278563.patch.68a2ba106b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278563#discussion_r1440939243
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bemoji/package.nix b/pkgs/by-name/be/bemoji/package.nix
> @@ -10,8 +10,8 @@ stdenvNoCC.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "marty-oehme";
>      repo = "bemoji";
> -    rev = version;
> -    hash = "sha256-XXNrUaS06UHF3cVfIfWjGF1sdPE709W2tFhfwTitzNs=";
> +    rev = "refs/tags/v${version}";

Isn't `rev = "v${version}"` enough?

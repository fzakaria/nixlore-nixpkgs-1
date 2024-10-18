From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Fri, 18 Oct 2024 13:52:30 +0000
Message-ID: <348756.rc1806529748@nixpkgs.nixlore.dev>
In-Reply-To: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1806529748
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "objfw";
> +  version = "1.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ObjFW";
> +    repo = "ObjFW";
> +    rev = "f33bd5b5dec1c30ba0a1f0d8ad8fbfa15a6ef3ff";

Could use a tag here.

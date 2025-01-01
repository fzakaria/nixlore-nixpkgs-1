From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: init at 4.30
Date: Wed, 01 Jan 2025 15:06:25 +0000
Message-ID: <368602.rc1900414997@nixpkgs.nixlore.dev>
In-Reply-To: <368602.patch.88d1dc0d4901@nixpkgs.nixlore.dev>
References: <368602@nixpkgs.nixlore.dev> <368602.patch.88d1dc0d4901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368602#discussion_r1900414997
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daisydisk/package.nix b/pkgs/by-name/da/daisydisk/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "daisydisk";
> +  version = "4.30";
> +
> +  src = fetchurl {
> +    url = "https://daisydiskapp.com/download/DaisyDisk.zip";

Shouldn't you use `fetchzip` for this?

From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: build from sources
Date: Wed, 18 Feb 2026 16:59:53 +0000
Message-ID: <395335.rc2823420193@nixpkgs.nixlore.dev>
In-Reply-To: <395335.rc2819227263@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev> <395335.rc2819227263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335#discussion_r2823420193
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
> @@ -1,30 +1,40 @@
> [...]
> -  nativeBuildInputs = [ makeBinaryWrapper ];
> -  buildInputs = [ jre ];
> +  mvnHash = "sha256-4LiYy/xOlyDpPFwn7t/8k0SsPljHt3BcMakMPWaVxMA=";
>  
> -  dontUnpack = true;
> +  nativeBuildInputs = [
> +    maven
> +    makeWrapper

This is according to the reference manual:
https://nixos.org/manual/nixpkgs/stable/#maven

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: build from sources
Date: Tue, 17 Feb 2026 21:44:52 +0000
Message-ID: <395335.rc2819227263@nixpkgs.nixlore.dev>
In-Reply-To: <395335.patch.a1f6ee9d284c@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev> <395335.patch.a1f6ee9d284c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335#discussion_r2819227263
X-GitHub-Login: marcin-serwin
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

Why did you change `makeBinaryWrapper` to `makeWrapper`?

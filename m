From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/shells: remove licenses.gpl2
Date: Thu, 23 May 2024 09:02:16 +0000
Message-ID: <313924.rc1611299266@nixpkgs.nixlore.dev>
In-Reply-To: <313924.patch.f57d95541284@nixpkgs.nixlore.dev>
References: <313924@nixpkgs.nixlore.dev> <313924.patch.f57d95541284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313924#discussion_r1611299266
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/grml-zsh-config/default.nix b/pkgs/shells/zsh/grml-zsh-config/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "grml's zsh setup";
>      homepage = "https://grml.org/zsh/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;

Both `$out/etc/zsh/keephack` and `$out/etc/zsh/zshrc` look gpl2Only:

https://github.com/grml/grml-etc-core/blob/bdc51f9788c98839cfcb248b9a16d87c8f99c3e2/etc/zsh/zshrc#L5

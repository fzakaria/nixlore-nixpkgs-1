From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/shells: remove licenses.gpl2
Date: Thu, 23 May 2024 15:17:45 +0000
Message-ID: <313924.rc1611891386@nixpkgs.nixlore.dev>
In-Reply-To: <313924.rc1611299266@nixpkgs.nixlore.dev>
References: <313924@nixpkgs.nixlore.dev> <313924.rc1611299266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313924#discussion_r1611891386
X-GitHub-Login: Lurkki14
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

This does mention gpl2Plus, so I reckon we need both https://github.com/grml/grml-etc-core/blob/bdc51f9788c98839cfcb248b9a16d87c8f99c3e2/etc/grml/screen_multisession#L5

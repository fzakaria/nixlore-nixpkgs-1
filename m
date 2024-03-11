From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.96 -> 0.97
Date: Mon, 11 Mar 2024 19:59:24 +0000
Message-ID: <295048.rc1520358558@nixpkgs.nixlore.dev>
In-Reply-To: <295048.rc1520298378@nixpkgs.nixlore.dev>
References: <295048@nixpkgs.nixlore.dev> <295048.rc1520298378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295048#discussion_r1520358558
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -49,12 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installCheckPhase = ''
>      runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "${finalAttrs.pname} ${finalAttrs.version}"
> +    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"

Do provide some context if you feel like it, I'm always happy to learn another aspect of nixpkgs that is new or unfamiliar to me :)

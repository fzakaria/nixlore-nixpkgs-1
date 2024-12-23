From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifimanager: 5.0.0 -> 5.0.5
Date: Mon, 23 Dec 2024 00:42:01 +0000
Message-ID: <367449.rc1895117529@nixpkgs.nixlore.dev>
In-Reply-To: <367449.rc1895065752@nixpkgs.nixlore.dev>
References: <367449@nixpkgs.nixlore.dev> <367449.rc1895065752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367449#discussion_r1895117529
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
> @@ -21,21 +21,24 @@ lib.throwIf (enableDragAndDrop && !hasDndSupport)
> [...]
> +
>      nativeBuildInputs =
> -      [
> -        python3.pkgs.setuptools
> -        python3.pkgs.setuptools-scm
> -      ]
> +      [ ]
>        ++ (lib.optionals enableDragAndDrop [

i see, all good then

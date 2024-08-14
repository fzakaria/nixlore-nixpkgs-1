From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Wed, 14 Aug 2024 03:53:21 +0000
Message-ID: <333137.rc1716275494@nixpkgs.nixlore.dev>
In-Reply-To: <333137.rc1716064781@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.rc1716064781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716275494
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -287,6 +287,34 @@ buildNpmPackage {
>  }
>  ```
>  
> +#### importNpmLock.buildNodeModules {#javascript-buildNpmPackage-importNpmLock.buildNodeModules}
> +
> +`importNpmLock.buildNodeModules` is a Nix function that requires the following optional arguments:

Do you have a suggestion for precise wording?

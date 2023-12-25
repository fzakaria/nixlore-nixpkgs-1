From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Mon, 25 Dec 2023 13:26:51 +0000
Message-ID: <275241.rc1436090676@nixpkgs.nixlore.dev>
In-Reply-To: <275241.rc1436082805@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev> <275241.rc1436082805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1436090676
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,18 +32,6 @@ final: _: {
>        {}
>      );
>  
> -  autoAddOpenGLRunpathHook =

That's odd. I already do this here: [`651a917` (#275241)](https://github.com/NixOS/nixpkgs/pull/275241/commits/651a917b9015ca2cb5e6870cc6f7c0b649989be3#diff-b4db74011c11cf9da1bf5ea678b9f161d1c930357ee2c04f2cce211fcaea60f4R52-R55)

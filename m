From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: add pbsds to maintainers
Date: Thu, 29 Aug 2024 03:53:08 +0000
Message-ID: <338085.rc1735532519@nixpkgs.nixlore.dev>
In-Reply-To: <338085.patch.f561cf57987c@nixpkgs.nixlore.dev>
References: <338085@nixpkgs.nixlore.dev> <338085.patch.f561cf57987c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338085#discussion_r1735532519
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
> @@ -93,6 +93,7 @@ let
>  
>      meta = {
>        homepage = "https://micro-editor.github.io";
> +      changelog = "https://github.com/zyedidia/micro/releases/tag/v${self.version}";

https://github.com/NixOS/nixpkgs/issues/336454

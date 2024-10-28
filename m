From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Mon, 28 Oct 2024 11:24:05 +0000
Message-ID: <326778.rc1818890704@nixpkgs.nixlore.dev>
In-Reply-To: <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1818890704
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  readline,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newlisp";
> +  version = "10.7.5";
> +
> +  src = fetchurl {

`fetchzip` is better than `fetchurl`, see https://discourse.nixos.org/t/fetchzip-or-fetchurl-which-should-i-use/36572/2

This is just a suggestion which does not block the merge of this PR.

From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Mon, 21 Oct 2024 18:10:51 +0000
Message-ID: <350201.rc1809270804@nixpkgs.nixlore.dev>
In-Reply-To: <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1809270804
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -63,17 +74,17 @@ stdenv.mkDerivation (finalAttrs: {
>    dontFixup = debug;
>    dontStrip = debug;
>  
> -  meta = with lib; {

Following this issue #208242 I think it is bette not to use the with lib for the meta field

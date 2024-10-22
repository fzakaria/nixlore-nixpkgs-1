From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Tue, 22 Oct 2024 06:10:22 +0000
Message-ID: <350201.rc1810008039@nixpkgs.nixlore.dev>
In-Reply-To: <350201.rc1809270804@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.rc1809270804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1810008039
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -63,17 +74,17 @@ stdenv.mkDerivation (finalAttrs: {
>    dontFixup = debug;
>    dontStrip = debug;
>  
> -  meta = with lib; {

So I did remove it.

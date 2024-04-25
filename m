From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Thu, 25 Apr 2024 11:57:46 +0000
Message-ID: <303912.rc1579346235@nixpkgs.nixlore.dev>
In-Reply-To: <303912.rc1579169178@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.rc1579169178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1579346235
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
> @@ -0,0 +1,47 @@
> +{ fetchFromGitHub
> +, pkg-config
> +, stdenv
> +, lib
> +# Package dependencies

I do that in most of my stuff to know which is general nix stuff and which are the actual package specific dependencies for this

From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 20 Mar 2024 23:03:13 +0000
Message-ID: <297434.rc1533015444@nixpkgs.nixlore.dev>
In-Reply-To: <297434.rc1532464929@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.rc1532464929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1533015444
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,39 @@
> +{ system ? builtins.currentSystem,

I find that neither sddm and lightdm set `passthru.tests`, and the tests is for nixos, I don't think it should be added for the package.

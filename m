From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 11:57:51 +0000
Message-ID: <263308.rc1371619436@nixpkgs.nixlore.dev>
In-Reply-To: <263308.patch.637718ac2a81@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.patch.637718ac2a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371619436
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -40,6 +40,8 @@ buildPythonPackage rec {
>      cd digitalocean
>    '';
>  
> +  disabledTests = ["TestFirewall"];

maybe add a comment why the test is disabled?

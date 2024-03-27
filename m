From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs/kde-pim: init
Date: Wed, 27 Mar 2024 22:51:08 +0000
Message-ID: <299599.rc1542128190@nixpkgs.nixlore.dev>
In-Reply-To: <299599.patch.aa5ebae159f7@nixpkgs.nixlore.dev>
References: <299599@nixpkgs.nixlore.dev> <299599.patch.aa5ebae159f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299599#discussion_r1542128190
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -206,6 +206,7 @@
>    ./programs/java.nix
>    ./programs/joycond-cemuhook.nix
>    ./programs/k3b.nix
> +  ./programs/kde-pin.nix

I think the name of this file is a typo, should be: `kde-pim.nix`

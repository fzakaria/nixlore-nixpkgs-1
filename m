From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Tue, 11 Jun 2024 14:53:47 +0000
Message-ID: <311189.rc1635035319@nixpkgs.nixlore.dev>
In-Reply-To: <311189.patch.f5443063a2a8@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.patch.f5443063a2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1635035319
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -219,12 +219,13 @@
>    ./programs/kbdlight.nix
>    ./programs/kclock.nix
>    ./programs/kdeconnect.nix
> +  ./programs/kubeswitch.nix
>    ./programs/ladybird.nix
>    ./programs/lazygit.nix
> -  ./programs/kubeswitch.nix
>    ./programs/less.nix

Could you leave this sort in another commit, or for another PR? It's not really relevant for localsend.

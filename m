From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Cut off virtualisation.vmVariant.virtualisation.vmVariant
Date: Tue, 18 Mar 2025 17:49:07 +0000
Message-ID: <390717.rc2001636114@nixpkgs.nixlore.dev>
In-Reply-To: <390717.patch.9aab8b86c708@nixpkgs.nixlore.dev>
References: <390717@nixpkgs.nixlore.dev> <390717.patch.9aab8b86c708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390717#discussion_r2001636114
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
> @@ -2,6 +2,7 @@
>    config,
>    extendModules,
>    lib,
> +  specialArgs,

This is now unused! :-)

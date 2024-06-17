From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: cleanup
Date: Mon, 17 Jun 2024 20:39:06 +0000
Message-ID: <318311.rc1643406330@nixpkgs.nixlore.dev>
In-Reply-To: <318311.patch.a70343050aa6@nixpkgs.nixlore.dev>
References: <318311@nixpkgs.nixlore.dev> <318311.patch.a70343050aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318311#discussion_r1643406330
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -52,7 +54,7 @@ in
>        description = "Whether to enable seamless mode. When activated windows from the guest appear next to the windows of the host.";
>      };
>  
> -    draganddrop = mkOption {
> +    dragAndDrop = mkOption {

This change of module parameters should not be backported. We typically don't do this on release branches, do we?

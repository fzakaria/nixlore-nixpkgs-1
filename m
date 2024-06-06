From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Thu, 06 Jun 2024 13:45:11 +0000
Message-ID: <303790.rc1629581272@nixpkgs.nixlore.dev>
In-Reply-To: <303790.rc1623468141@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev> <303790.rc1623468141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#discussion_r1629581272
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -52,7 +52,7 @@ in
>        description = "Whether to enable seamless mode. When activated windows from the guest appear next to the windows of the host.";
>      };
>  
> -    draganddrop = mkOption {
> +    dragAndDrop = mkOption {

added #317756

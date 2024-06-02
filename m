From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Sun, 02 Jun 2024 15:04:39 +0000
Message-ID: <303790.rc1623468141@nixpkgs.nixlore.dev>
In-Reply-To: <303790.patch.64512b62004d@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev> <303790.patch.64512b62004d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#discussion_r1623468141
X-GitHub-Login: SuperSandro2000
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

This should have received a mkRenamedOption

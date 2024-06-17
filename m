From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: cleanup
Date: Mon, 17 Jun 2024 22:11:34 +0000
Message-ID: <318311.rc1643483661@nixpkgs.nixlore.dev>
In-Reply-To: <318311.rc1643406330@nixpkgs.nixlore.dev>
References: <318311@nixpkgs.nixlore.dev> <318311.rc1643406330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318311#discussion_r1643483661
X-GitHub-Login: lelgenio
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

Yeah, I added it due to [this](https://github.com/NixOS/nixpkgs/pull/316400#discussion_r1627348536) comment, tbh.

I'll undo the rename-related changes

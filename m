From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: cleanup
Date: Wed, 05 Jun 2024 09:24:06 +0000
Message-ID: <316400.rc1627348536@nixpkgs.nixlore.dev>
In-Reply-To: <316400.rc1623850577@nixpkgs.nixlore.dev>
References: <316400@nixpkgs.nixlore.dev> <316400.rc1623850577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316400#discussion_r1627348536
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

I think the mkRenamedOption was missed here which wouldn't make this a problem

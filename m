From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: cleanup
Date: Mon, 03 Jun 2024 06:36:34 +0000
Message-ID: <316400.rc1623850577@nixpkgs.nixlore.dev>
In-Reply-To: <316400.patch.0dd00001ed28@nixpkgs.nixlore.dev>
References: <316400@nixpkgs.nixlore.dev> <316400.patch.0dd00001ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316400#discussion_r1623850577
X-GitHub-Login: blitz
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

We shouldn't break people's configs in the release branch. What are your thoughts here?

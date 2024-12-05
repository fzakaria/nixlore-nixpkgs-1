From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:23:26 +0000
Message-ID: <353651.rc1871691476@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871637552@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871637552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871691476
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +            default = "/var/lib/conduwuit/";
> +            description = ''
> +              Path to the conduwuit database, the directory where conduwuit will save its data.
> +              To change this value the DynamicUser feature has to be disabled for the conduwuit
> +              systemd service.
> +            '';
> +          };
> +          global.allow_check_for_updates = lib.mkOption {

It's a very flexible endpoint that I can use for anything announcement-related: https://pupbrain.dev/check-for-updates/stable

There have also been security-related announcements before. I don't see why it needs to be removed from here.

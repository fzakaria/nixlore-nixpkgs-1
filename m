From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Tue, 01 Apr 2025 18:46:47 +0000
Message-ID: <392018.rc2023499630@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2023499630
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.md b/nixos/modules/services/networking/anubis.md
> @@ -0,0 +1,66 @@
> [...]
> +```
> +
> +If Unix domain sockets are not needed or desired, this module supports operating with only TCP sockets.
> +
> +```nix
> +{
> +  services.anubis = {
> +    createDefaultUser = false; # take advantage of systemd's DynamicUser

Ahh, I was going to merge and thought to check this doc. You'll need to update this example now.

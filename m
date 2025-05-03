From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: init module
Date: Sat, 03 May 2025 16:04:58 +0000
Message-ID: <403759.rc2072421130@nixpkgs.nixlore.dev>
In-Reply-To: <403759.patch.e33798277b4c@nixpkgs.nixlore.dev>
References: <403759@nixpkgs.nixlore.dev> <403759.patch.e33798277b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403759#discussion_r2072421130
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +          services.${systemdName} = {
> +            inherit description;
> +
> +            serviceConfig = {
> +              Type = "oneshot";
> +              User = "root";
> +              Group = "root";

I'm curious about this. Should it be `root` here?

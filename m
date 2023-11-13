From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Mon, 13 Nov 2023 17:15:29 +0000
Message-ID: <267248.rc1391433253@nixpkgs.nixlore.dev>
In-Reply-To: <267248.rc1391424742@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev> <267248.rc1391424742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#discussion_r1391433253
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -139,6 +139,8 @@
>  
>  - [c2FmZQ](https://github.com/c2FmZQ/c2FmZQ/), an application that can securely encrypt, store, and share files, including but not limited to pictures and videos. Available as [services.c2fmzq-server](#opt-services.c2fmzq-server.enable).
>  
> +- [forgejo](https://forgejo.org/), a git forge. Previously deployed as a drop-in to gitea. Available as [services.forgejo](#opt-services.forgejo.enable). See migration instructions in [manual](https://nixos.org/manual/nixos/stable#module-forgejo)

Possibly also add that the migration from the drop-in package with gitea module to the new forgejo module does not have to happen immediately. This can be relevant for automated rollouts of unattended upgrades, where manual migration steps shall be avoided.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 20 Aug 2024 16:41:20 +0000
Message-ID: <324127.rc1723633935@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1723633935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -309,6 +311,8 @@
>  
>  - The `services.trust-dns` module has been renamed to `services.hickory-dns`.
>  
> +- The legacy `immich-cli` package has been replaced with the new cli under 'immich.cli'.

This means it will not be discoverable from s.n.o. anymore. Does it make sense to use the CLI from a remote machine to interact with Immich?

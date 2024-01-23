From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Tue, 23 Jan 2024 22:46:29 +0000
Message-ID: <276306.rc1464085219@nixpkgs.nixlore.dev>
In-Reply-To: <276306.patch.3092020c0c9b@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev> <276306.patch.3092020c0c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#discussion_r1464085219
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -41,6 +41,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `nitter` requires a `guest_accounts.jsonl` to be provided as a path or loaded into the default location at `/var/lib/nitter/guest_accounts.jsonl`. See [Guest Account Branch Deployment](https://github.com/zedeus/nitter/wiki/Guest-Account-Branch-Deployment) for details.
>  
> +- `services.aria2.rpcSecret` has been replaced with `services.aria2.rpcSecretFile`.

Could you add a bit more information to help users migrate? As an example you can check the release note 19.09 for `services.gitlab`

https://github.com/NixOS/nixpkgs/blob/24bd0c9a97a61b7cc9b8676155e0067e119cd00c/nixos/doc/manual/release-notes/rl-1909.section.md?plain=1#L213

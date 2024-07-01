From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Mon, 01 Jul 2024 05:17:51 +0000
Message-ID: <318892.rc1660470684@nixpkgs.nixlore.dev>
In-Reply-To: <318892.patch.54698e8db657@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.patch.54698e8db657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1660470684
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -44,7 +44,7 @@
>  , statix
>  , stylish-haskell
>  , tabnine
> -, taskwarrior
> +, taskwarrior3

Several, if not many, people seem to prefer to use Git to manage task data. For example, see [this discussion](https://www.reddit.com/r/taskwarrior/comments/1dffv6b/should_i_use_task_warrior_v3_or_v2/). The current option for them is to stick with TaskWarrior 2. Therefore, perhaps instead of replacing `taskwarrior` with `taskwarrior3`, keeping both of them is better here?

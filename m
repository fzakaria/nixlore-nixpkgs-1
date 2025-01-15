From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:50:16 +0000
Message-ID: <374132.rc1917317762@nixpkgs.nixlore.dev>
In-Reply-To: <374132@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917317762
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -107,6 +107,8 @@
>  
>  - [git-worktree-switcher](https://github.com/mateusauler/git-worktree-switcher), switch between git worktrees with speed. Available as [programs.git-worktree-switcher](#opt-programs.git-worktree-switcher.enable)
>  
> +- [VenCloud](https://github.com/vencord/vencloud), a cloud sync service for [vencord](https://github.com/Vendicated/Vencord). Available as [services.vencloud](#opt-programs.vencloud)

```suggestion
- [Vencloud](https://github.com/vencord/vencloud) is a cloud settings sync API for [Vencord](https://github.com/Vendicated/Vencord). Available as [services.vencloud](#opt-services.vencloud)
```

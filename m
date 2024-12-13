From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cinnamon: Do not set QT_QPA_PLATFORMTHEME
Date: Fri, 13 Dec 2024 05:20:10 +0000
Message-ID: <364267.rc1883311709@nixpkgs.nixlore.dev>
In-Reply-To: <364267.patch.7e685d369325@nixpkgs.nixlore.dev>
References: <364267@nixpkgs.nixlore.dev> <364267.patch.7e685d369325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364267#discussion_r1883311709
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -109,7 +109,8 @@
> 
> -- Cinnamon has been updated to 6.4.
> +- Cinnamon has been updated to 6.4, please check the [upstream announcement](https://www.linuxmint.com/rel_xia_whatsnew.php) for more details.
> +  - Following [changes in Mint 22](https://github.com/linuxmint/mintupgrade/commit/f239cde908288b8c250f938e7311c7ffbc16bd59) we are no longer overriding Qt application styles, you can still restore the previous default with `qt.style = "gtk2"` and `qt.platformTheme = "gtk2"`.

Nit:

```suggestion
  - Following [changes in Mint 22](https://github.com/linuxmint/mintupgrade/commit/f239cde908288b8c250f938e7311c7ffbc16bd59) we are no longer overriding Qt application styles. You can still restore the previous default with `qt.style = "gtk2"` and `qt.platformTheme = "gtk2"`.
```

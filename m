From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 8.0.3 -> 9.0.0
Date: Mon, 14 Oct 2024 13:04:53 +0000
Message-ID: <346873.rc1799466593@nixpkgs.nixlore.dev>
In-Reply-To: <346873.rc1798556598@nixpkgs.nixlore.dev>
References: <346873@nixpkgs.nixlore.dev> <346873.rc1798556598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346873#discussion_r1799466593
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -42,6 +42,8 @@
>    Users can use it by `services.displayManager.ly.enable` and config it by
>    `services.displayManager.ly.settings` to generate `/etc/ly/config.ini`
>  
> +- `forgejo` has been upgraded to version 9.0, see the [release notes](https://codeberg.org/forgejo/forgejo/milestone/7235).

I mean if v10 releases, you probably don't want an upgrade without explicitly upgrading, while being on stable.
So my thought was to have `forgejo_9`, remove that once it's EOL and introduce `forgejo_10` once it releases.

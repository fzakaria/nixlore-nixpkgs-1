From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zx: 7.2.3 -> 8.1.2
Date: Mon, 06 May 2024 13:44:21 +0000
Message-ID: <309121.rc1591037318@nixpkgs.nixlore.dev>
In-Reply-To: <309121.rc1590820886@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev> <309121.rc1590820886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121#discussion_r1591037318
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -238,6 +238,13 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `unrar` was updated to v7. See [changelog](https://www.rarlab.com/unrar7notes.htm) for more information.
>  
> +- `zx` was updated to v8, which introduces several breaking changes, namely:
> +  `$.verbose` now defaults to `false` (but errors are still printed to `stderr`);
> +  `ssh` API was dropped in favor of using the [webpod](https://github.com/webpod/webpod) package;
> +  `powershell` is not automatically setup on Windows by default anymore;

@kirillrdy not gonna lie, I actually laughed out loud when I read your comment. You're absolutely right. I rewrote the changelog and didn't even give it a second thought.

On a separate note: should I just link the changelog and avoid summarizing the changes themselves entirely? I saw a mixed of both approaches in the release notes.
**edit**: ended up removing the enumeration of individual breaking changes ([here](https://github.com/NixOS/nixpkgs/pull/309121/commits/6feb35885b36930c4b8bbc1298f80c626f73c713)).

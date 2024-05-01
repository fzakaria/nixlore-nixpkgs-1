From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: 1.6.0 -> 1.12.0, rename to redocly
Date: Wed, 01 May 2024 21:58:34 +0000
Message-ID: <304094.rc1586870071@nixpkgs.nixlore.dev>
In-Reply-To: <304094@nixpkgs.nixlore.dev>
References: <304094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304094#discussion_r1586870071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -456,6 +456,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The initrd ssh daemon module got a new option to add authorized keys via a list of files using `boot.initrd.network.ssh.authorizedKeyFiles`.
>  
> +- The `redocly-cli` package has been renamed to `redocly`. The old package was aliased for backwards compatibility.
> +

```suggestion
```
if we add an entry to aliases.nix, there is nothing people need to know about and they can fix the warning at some point.

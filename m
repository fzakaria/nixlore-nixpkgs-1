From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Mon, 27 May 2024 15:40:05 +0000
Message-ID: <313760.rc1616203520@nixpkgs.nixlore.dev>
In-Reply-To: <313760.r2081178551@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev> <313760.r2081178551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#discussion_r1616203520
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/bun.nix b/pkgs/development/web/bun/bun.nix
> @@ -0,0 +1,87 @@
> [...]
> +, openssl
> +, writeShellScript
> +, curl
> +, jq
> +, common-updater-scripts
> +}:
> +
> +{ sources, version }:

```suggestion
{ src, version, baseline ? null }:
```

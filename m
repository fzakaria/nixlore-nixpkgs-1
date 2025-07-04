From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 00:46:02 +0000
Message-ID: <418337.rc2183991174@nixpkgs.nixlore.dev>
In-Reply-To: <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2183991174
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -1,8 +1,13 @@
> [...]
> +  nodejs,
> +  yarn,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  yarnInstallHook,
>    fetchYarnDeps,
>    go,
>    versionCheckHook,

For `test-litd-app` (see below):
```suggestion
  versionCheckHook,
  testers,
  curl,
  lightning-terminal,
```

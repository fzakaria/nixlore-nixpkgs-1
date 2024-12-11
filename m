From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: init at 0-unstable-2024-07-06
Date: Wed, 11 Dec 2024 19:05:35 +0000
Message-ID: <364317.rc1880764951@nixpkgs.nixlore.dev>
In-Reply-To: <364317.patch.af4fb1e898fc@nixpkgs.nixlore.dev>
References: <364317@nixpkgs.nixlore.dev> <364317.patch.af4fb1e898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364317#discussion_r1880764951
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitLab,
> +  unstableGitUpdater,
> +}:
> +buildGoModule {
> +  pname = "webtunnel";
> +  version = "unstable-2024-07-06"; # package is not versioned upstream

```suggestion
  version = "0-unstable-2024-07-06"; # package is not versioned upstream
```

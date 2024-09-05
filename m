From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: fix startup
Date: Thu, 05 Sep 2024 00:52:40 +0000
Message-ID: <339611.rc1744665614@nixpkgs.nixlore.dev>
In-Reply-To: <339611.patch.750a94a55122@nixpkgs.nixlore.dev>
References: <339611@nixpkgs.nixlore.dev> <339611.patch.750a94a55122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339611#discussion_r1744665614
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -5,6 +5,7 @@
>  , installShellFiles
>  , nixosTests
>  , enableDbusUi ? true
> +, wrapGAppsHook

```suggestion
, wrapGAppsHook3
```

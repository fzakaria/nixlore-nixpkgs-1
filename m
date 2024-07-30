From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.plugin-sudope: init at 0-unstable-2021-04-11
Date: Tue, 30 Jul 2024 06:40:12 +0000
Message-ID: <318936.rc1696393079@nixpkgs.nixlore.dev>
In-Reply-To: <318936.patch.caacc20216aa@nixpkgs.nixlore.dev>
References: <318936@nixpkgs.nixlore.dev> <318936.patch.caacc20216aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318936#discussion_r1696393079
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/plugin-sudope.nix b/pkgs/shells/fish/plugins/plugin-sudope.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildFishPlugin,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +buildFishPlugin {
> +  pname = "plugin-sudope";
> +  version = "unstable-2021-04-11";

Unstable versions should start with `0` (see [Package Naming](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming))

```suggestion
  version = "0-unstable-2021-04-11";
```

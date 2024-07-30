From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fish-you-should-use: init at 0-unstable-2022-02-13
Date: Tue, 30 Jul 2024 06:44:48 +0000
Message-ID: <318939.rc1696397876@nixpkgs.nixlore.dev>
In-Reply-To: <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
References: <318939@nixpkgs.nixlore.dev> <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318939#discussion_r1696397876
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-you-should-use.nix b/pkgs/shells/fish/plugins/fish-you-should-use.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildFishPlugin,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +buildFishPlugin {
> +  pname = "fish-you-should-use";
> +  version = "unstable-2022-02-13";

Unstable versions should start with `0` (see [Package Naming](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming))

```suggestion
  version = "0-unstable-2022-02-13";
```

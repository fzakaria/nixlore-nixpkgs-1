From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 16 Sep 2024 18:24:54 +0000
Message-ID: <288443.rc1761649336@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.0cbfabfa486e@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.0cbfabfa486e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1761649336
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  nixosTests,
> +  fetchFromGitHub,
> +  buildNpmPackage,
> +  buildGoModule,
> +}:
> +let
> +  name = "broadcast-box";
> +  version = "2024-07-15";

As per https://github.com/NixOS/nixpkgs/blob/3540ebe5534a9e7f38b3c782dba8a03eaeae7303/pkgs/README.md#versioning this should start with `0-unstable-`, unless upstream starts tagging commits.

```suggestion
  version = "0-unstable-2024-07-15";
```

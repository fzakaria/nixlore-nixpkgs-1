From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Tue, 14 Jan 2025 13:34:36 +0000
Message-ID: <362006.rc1914820648@nixpkgs.nixlore.dev>
In-Reply-To: <362006.patch.4e62d6fd5a9f@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.patch.4e62d6fd5a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1914820648
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitiles,
> +  lib,
> +}:
> +let
> +  commit = "500493c154652d6986a34b341e98df244ae1ad0d";
> +  git-repo = "https://chromium.googlesource.com/infra/luci/luci-go";
> +in
> +buildGoModule rec {

```suggestion
buildGoModule {
```

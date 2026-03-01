From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsrcdump: init at 0-unstable-2023-12-30
Date: Sun, 01 Mar 2026 02:42:33 +0000
Message-ID: <412139.rc2868251623@nixpkgs.nixlore.dev>
In-Reply-To: <412139.patch.e854601df586@nixpkgs.nixlore.dev>
References: <412139@nixpkgs.nixlore.dev> <412139.patch.e854601df586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412139#discussion_r2868251623
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsrcdump/package.nix b/pkgs/by-name/rs/rsrcdump/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  fetchFromGitHub,
> +  python3Packages,
> +  lib,
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "rsrcdump";
> +  version = "0-unstable-2023-12-30";

There was a recent update, could you bump?

`0.1.0-unstable-2025-09-10` [a7933f3](https://github.com/jorio/rsrcdump/commit/a7933f3731ed85921a322036c9338b20f33de7b4)

```suggestion
  version = "0.1.0-unstable-2023-12-30";
```

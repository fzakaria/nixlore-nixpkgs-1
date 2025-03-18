From: "Kairixir" <Kairixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 4.0.0 -> 4.0.2
Date: Tue, 18 Mar 2025 12:07:06 +0000
Message-ID: <390194.rc2000901783@nixpkgs.nixlore.dev>
In-Reply-To: <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
References: <390194@nixpkgs.nixlore.dev> <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390194#discussion_r2000901783
X-GitHub-Login: Kairixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -84,28 +84,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        suffix = "macos-universal.dmg";
> +        hash = "sha256-e6D3PK6WRVnpzhuC6w3STE+h1R3tkZ85OXzKUus6SbM=";
>        };
>        "aarch64-darwin" = fetchArtifact {
> -        filename = "Spotube-macos-universal.dmg";
> -        hash = "sha256-ielRdH+D1QdrKH4OxQFdw6rpzURBs/dRf/synS/Vrdk=";
> +        suffix = "macos-universal.dmg";
> +        hash = "sha256-e6D3PK6WRVnpzhuC6w3STE+h1R3tkZ85OXzKUus6SbM=";

```suggestion
        hash = "sha256-0eNeMpC8usPfbuh2aj43n6KLysRQ55yLdOT7Z5faVLU=";
```

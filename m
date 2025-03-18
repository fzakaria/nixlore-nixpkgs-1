From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunxi-tools: bump and add update script
Date: Tue, 18 Mar 2025 17:55:29 +0000
Message-ID: <375258.rc2001653146@nixpkgs.nixlore.dev>
In-Reply-To: <375258.patch.0579a32cad6c@nixpkgs.nixlore.dev>
References: <375258@nixpkgs.nixlore.dev> <375258.patch.0579a32cad6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375258#discussion_r2001653146
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
> @@ -6,17 +6,18 @@
> [...]
> +  unstableGitUpdater,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "sunxi-tools";
> -  version = "unstable-2021-08-29";
> +  version = "unstable-2024-10-13";

```suggestion
  version = "0-unstable-2024-10-13";
```
New policy, all versions must start with a digit.

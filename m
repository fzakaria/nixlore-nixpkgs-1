From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uudeview: 0.5.20 -> 0.5.20-unstable-2025-03-20, update repo, fixes build
Date: Sat, 31 May 2025 01:22:39 +0000
Message-ID: <411084.rc2116968870@nixpkgs.nixlore.dev>
In-Reply-To: <411084.patch.b8c610d7beff@nixpkgs.nixlore.dev>
References: <411084@nixpkgs.nixlore.dev> <411084.patch.b8c610d7beff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411084#discussion_r2116968870
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uudeview/package.nix b/pkgs/by-name/uu/uudeview/package.nix
> @@ -1,42 +1,35 @@
> [...]
>    tk,
> +  autoreconfHook,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "uudeview";
> -  version = "0.5.20";
> +  version = "0.5.20+20250320";

The version number should be the following:

```suggestion
  version = "0.5.20-unstable-2025-03-20";
```

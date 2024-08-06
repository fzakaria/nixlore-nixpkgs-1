From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsncd: unstable-2024-03-18 -> unstable-2024-08-06
Date: Tue, 06 Aug 2024 20:01:25 +0000
Message-ID: <332688.rc1706050180@nixpkgs.nixlore.dev>
In-Reply-To: <332688.patch.18ee1a3515ff@nixpkgs.nixlore.dev>
References: <332688@nixpkgs.nixlore.dev> <332688.patch.18ee1a3515ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332688#discussion_r1706050180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
> @@ -2,21 +2,29 @@
> [...]
> -, nix-gitignore
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {
>    pname = "nsncd";
> -  version = "unstable-2024-03-18";
> +  version = "unstable-2024-08-06";

```suggestion
  version = "1.4.1-unstable-2024-04-10";
```
that is supposed to be the date of the commit

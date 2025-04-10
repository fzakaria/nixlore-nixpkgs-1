From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Thu, 10 Apr 2025 08:36:45 +0000
Message-ID: <396950.rc2036823141@nixpkgs.nixlore.dev>
In-Reply-To: <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2036823141
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -5,20 +5,21 @@
> [...]
>    nwjs,
>    python3,
>  }:
>  
>  let
>    # Use unstable because it has improvements for finding python
> -  version = "0-unstable-2024-11-18";
> +  version = "0-unstable-2025-03-08";

We need to use the [latest release tag](https://github.com/FPGAwars/icestudio/tags), else the update script will fail. The commit and PR titles will need to be updated as well.

```suggestion
  version = "0.12-unstable-2025-03-08";
```

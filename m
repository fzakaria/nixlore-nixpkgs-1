From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: 2.16.1 -> 2.17.0
Date: Fri, 23 May 2025 19:08:09 +0000
Message-ID: <410216.rc2105262890@nixpkgs.nixlore.dev>
In-Reply-To: <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
References: <410216@nixpkgs.nixlore.dev> <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410216#discussion_r2105262890
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -3,12 +3,11 @@
> [...]
> -  pnpm_9,
> +  pnpm_10,
>    nodejs,
>    python3,
>    makeWrapper,
> -  # Upstream uses EOL Electron 31.  Use next oldest version.
> -  electron_34,
> +  electron_36,

We should still have a comment here explaining why we're pinning a specific electron version.
```suggestion
  # Electron updates frequently break Heroic, so pin same version as upstream.
  electron_36,
```

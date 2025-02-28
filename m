From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Fri, 28 Feb 2025 22:06:12 +0000
Message-ID: <371906.rc1976058330@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1976058330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  jq,
> +  faketty,
> +  xcbuild,
> +  tzdata,
> +}:
> +buildGoModule rec {
> +  pname = "statping-ng";
> +  version = "v0.91.0";

The version should not have `v`:

```suggestion
  version = "0.91.0";
```

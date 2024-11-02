From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visp: init at 3.6.0
Date: Sat, 02 Nov 2024 13:45:38 +0000
Message-ID: <333473.rc1826571919@nixpkgs.nixlore.dev>
In-Reply-To: <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
References: <333473@nixpkgs.nixlore.dev> <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333473#discussion_r1826571919
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    hash = "sha256-m5Tmr+cZab7eSjmbXb8HpJpFHb0UYFTyimY+CkfBIAo=";
> +  };
> +
> +  patches = [
> +    # fix for absolute install paths
> +    # this was merged upstream, and can be removed on next release
> +    (fetchpatch {
> +      url = "https://github.com/lagadic/visp/pull/1416/commits/fdda5620389badee998fe1926ddd3b46f7a6bcd8.patch";

```suggestion
      url = "https://github.com/lagadic/visp/commit/fdda5620389badee998fe1926ddd3b46f7a6bcd8.patch";
```

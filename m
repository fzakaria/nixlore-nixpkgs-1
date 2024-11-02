From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visp: init at 3.6.0
Date: Sat, 02 Nov 2024 13:45:29 +0000
Message-ID: <333473.rc1826571879@nixpkgs.nixlore.dev>
In-Reply-To: <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
References: <333473@nixpkgs.nixlore.dev> <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333473#discussion_r1826571879
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      url = "https://github.com/lagadic/visp/pull/1416/commits/fdda5620389badee998fe1926ddd3b46f7a6bcd8.patch";
> +      hash = "sha256-W3vvBdQdp59WAMjuucNoWI0eCyPHjWerl7VCNcPVvzI=";
> +    })
> +
> +    # fix for opencv new Universal Intrinsic API
> +    # this was merged upstream, and can be removed on next release
> +    (fetchpatch {
> +      url = "https://github.com/lagadic/visp/pull/1310/commits/9ed0300507e13dddd83fd62a799f5039025ea44e.patch";

```suggestion
      url = "https://github.com/lagadic/visp/commit/9ed0300507e13dddd83fd62a799f5039025ea44e.patch";
```

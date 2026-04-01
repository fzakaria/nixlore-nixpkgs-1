From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Wed, 01 Apr 2026 12:04:48 +0000
Message-ID: <401564.rc3021654909@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r3021654909
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "opencv-contrib-python"
> +  ];
> +
> +  disabledTests = [
> +    # requires write permission in $HOME
> +    # "test_cli"
> +    # "test_scan_haze_maxarea"
> +    # "test_scan_haze"

```suggestion
```

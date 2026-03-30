From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Mon, 30 Mar 2026 21:46:01 +0000
Message-ID: <401564.rc3012353968@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r3012353968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "opencv-contrib-python"
> +  ];
> +
> +  disabledTests = [
> +    # requires write permission in $HOME
> +    "test_cli"
> +    "test_scan_haze_maxarea"
> +    "test_scan_haze"

```suggestion
```
Using writableTmpDirAsHomeHook does not fix that?

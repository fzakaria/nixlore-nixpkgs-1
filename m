From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loompy: init at 3.0.7
Date: Tue, 24 Sep 2024 01:11:33 +0000
Message-ID: <344042.rc1772403694@nixpkgs.nixlore.dev>
In-Reply-To: <344042.patch.857db009bc4a@nixpkgs.nixlore.dev>
References: <344042@nixpkgs.nixlore.dev> <344042.patch.857db009bc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344042#discussion_r1772403694
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # Deprecated numpy attributes access
> +    disabledTests = [
> +      "test_scan_with_default_ordering"
> +      "test_get"
> +    ];
> +
> +    meta = {
> +      changelog = "https://loompy.org/";

```suggestion
      changelog = "https://github.com/linnarsson-lab/loompy/releases";
```

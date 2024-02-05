From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Mon, 05 Feb 2024 14:49:36 +0000
Message-ID: <283860.rc1478373751@nixpkgs.nixlore.dev>
In-Reply-To: <283860.patch.d3bca4cb5d79@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.patch.d3bca4cb5d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1478373751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  passthru = { inherit jdk; };
> +
> +  meta = {
> +    homepage = "https://infinitekind.com/moneydance";
> +    description =
> +      "An easy to use and full-featured personal finance app that doesn't compromise your privacy";

```suggestion
    description = "An easy to use and full-featured personal finance app that doesn't compromise your privacy";
```

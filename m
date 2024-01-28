From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sun, 28 Jan 2024 13:49:24 +0000
Message-ID: <283860.rc1468864790@nixpkgs.nixlore.dev>
In-Reply-To: <283860.patch.d3bca4cb5d79@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.patch.d3bca4cb5d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468864790
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  passthru = { inherit jdk; };
> +
> +  meta = {
> +    homepage = "https://infinitekind.com/moneydance";
> +    description =
> +      "Moneydance is an easy to use and full-featured personal finance app that doesn't compromise your privacy";

See [the documentation](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description), you shouldn't repeat the name of package in the description.

```suggestion
      "An easy to use and full-featured personal finance app that doesn't compromise your privacy";
```

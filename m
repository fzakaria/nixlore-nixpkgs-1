From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jxlpy: init at 0.9.5
Date: Wed, 21 Aug 2024 23:43:32 +0000
Message-ID: <334948.rc1725967038@nixpkgs.nixlore.dev>
In-Reply-To: <334948.patch.82c09b6d343e@nixpkgs.nixlore.dev>
References: <334948@nixpkgs.nixlore.dev> <334948.patch.82c09b6d343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334948#discussion_r1725967038
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jxlpy/default.nix b/pkgs/development/python-modules/jxlpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ libjxl ];
> +
> +  pythonImportsCheck = [ "jxlpy" ];
> +
> +  meta = {
> +    description = "Cython bindings and Pillow plugin for JPEG XL";
> +    homepage = "https://github.com/olokelo/jxlpy";

```suggestion
    homepage = "https://github.com/olokelo/jxlpy";
    changelog = "https://github.com/olokelo/jxlpy/releases/tag/${version}";
```
Adding `meta.changelog` is helpful for future updates.

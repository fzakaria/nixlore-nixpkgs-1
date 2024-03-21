From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.symspellpy: init at 6.7.6
Date: Thu, 21 Mar 2024 10:35:05 +0000
Message-ID: <297516.rc1533618537@nixpkgs.nixlore.dev>
In-Reply-To: <297516.patch.0a0938a1ec66@nixpkgs.nixlore.dev>
References: <297516@nixpkgs.nixlore.dev> <297516.patch.0a0938a1ec66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297516#discussion_r1533618537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pythonImportsCheck = [
> +    "symspellpy"
> +    "symspellpy.symspellpy"
> +  ];
> +
> +  meta = with lib;
> +    {
> +      description = "symspellpy is a Python port of SymSpell v6.7.1, which provides much higher speed and lower memory consumption";

```suggestion
      description = "Python port of SymSpell v6.7.1, which provides much higher speed and lower memory consumption";
```
Please don't repeat the package name.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy-groupies: init at 0.11.2
Date: Sun, 04 Aug 2024 05:03:50 +0000
Message-ID: <332158.rc1703046621@nixpkgs.nixlore.dev>
In-Reply-To: <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
References: <332158@nixpkgs.nixlore.dev> <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332158#discussion_r1703046621
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    numba
> +    pandas
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ml31415/numpy-groupies";

```suggestion
    homepage = "https://github.com/ml31415/numpy-groupies";
    changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/v${version}";
```
Adding `meta.changelog` is useful for future updates.

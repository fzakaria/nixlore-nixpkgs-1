From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: switch to podofo 0.10, adopt, refactor
Date: Wed, 30 Jul 2025 14:44:28 +0000
Message-ID: <413435.rc2242952257@nixpkgs.nixlore.dev>
In-Reply-To: <413435.patch.2c427afa71c0@nixpkgs.nixlore.dev>
References: <413435@nixpkgs.nixlore.dev> <413435.patch.2c427afa71c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413435#discussion_r2242952257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    extra-cmake-modules
> +    # begin qt libs
> +    kdoctools
> +    wrapQtAppsHook
> +  ];
> +
> +  propagatedBuildInputs = with libsForQt5; [
> +    # begin qt libs

```suggestion
```
Those are not persay qt libs but kde/plasma libs. Lets just drop the comment to avoid confusion.

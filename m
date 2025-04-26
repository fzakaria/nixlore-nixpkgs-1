From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 26 Apr 2025 04:06:13 +0000
Message-ID: <401753.rc2061149467@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2061149467
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python3
> +    ruby
> +    swig
> +  ];
> +
> +  meta = {
> +    description = "Math classes and functions for robot applications";
> +    homepage = "https://gazebosim.org/home";

```suggestion
    homepage = "https://gazebosim.org/home";
    downloadPage = "https://github.com/gazebosim/gz-math";
```

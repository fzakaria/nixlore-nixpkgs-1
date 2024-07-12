From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Fri, 12 Jul 2024 09:08:42 +0000
Message-ID: <325630.rc1675558550@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675558550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      openssl
> +    ];
> +
> +    nativeBuildInputs = [cmake];
> +
> +    meta = {
> +      description = "Shark is a fast, modular, general open-source C++ machine learning library";
> +      homepage = "http://shark-ml.github.io/Shark/";

```suggestion
      homepage = "https://shark-ml.github.io/Shark/";
```

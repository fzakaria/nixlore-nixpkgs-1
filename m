From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sun, 03 Nov 2024 13:14:22 +0000
Message-ID: <325630.rc1826980184@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1826980184
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    boost
> +    openssl
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "Shark is a fast, modular, general open-source C++ machine learning library";

```suggestion
    description = "Fast, modular, general open-source C++ machine learning library";
```

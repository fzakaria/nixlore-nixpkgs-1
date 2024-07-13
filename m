From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 17:32:55 +0000
Message-ID: <325630.rc1676865189@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675558550@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675558550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676865189
X-GitHub-Login: daspk04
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

Thanks @SuperSandro2000. I have updated it.

From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 16:02:02 +0000
Message-ID: <372723.rc1944991297@nixpkgs.nixlore.dev>
In-Reply-To: <372723.rc1944280192@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.rc1944280192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944991297
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckx/package.nix b/pkgs/by-name/du/duckx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    # https://github.com/amiremohamadi/DuckX/issues/92
> +    "-DCMAKE_CXX_STANDARD=14"
> +  ];
> +
> +  meta = with lib; {

Oh! ok. I get that now. Thanks! I'll get on that.

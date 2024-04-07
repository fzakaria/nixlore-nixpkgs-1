From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sun, 07 Apr 2024 21:04:02 +0000
Message-ID: <288644.rc1555086367@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1555086367
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    python3
> +    cargo
> +    rustc
> +    cmake
> +    clang
> +    zlib
> +    libxml2
> +    libedit

Did you mean for these three to be in `buildInputs`?

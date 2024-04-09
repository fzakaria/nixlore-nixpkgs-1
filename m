From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 09 Apr 2024 13:58:08 +0000
Message-ID: <288644.rc1557678986@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1555086367@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1555086367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1557678986
X-GitHub-Login: errnoh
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

Fixed

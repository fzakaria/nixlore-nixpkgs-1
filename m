From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.3
Date: Mon, 02 Jun 2025 16:35:37 +0000
Message-ID: <413231.rc2121658040@nixpkgs.nixlore.dev>
In-Reply-To: <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
References: <413231@nixpkgs.nixlore.dev> <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413231#discussion_r2121658040
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -49,15 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  # Like `FLB_PREFER_SYSTEM_LIBS`, several CMake options aren't documented.
> -  #
> -  # See https://github.com/fluent/fluent-bit/blob/v3.2.6/CMakeLists.txt#L111-L157.
> -  #
> -  # The CMake options may differ across target platforms. We'll stick to the minimum.
> -  #
> -  # See https://github.com/fluent/fluent-bit/tree/v3.2.6/packaging/distros.
> +  # See https://github.com/fluent/fluent-bit/blob/v4.0.2/CMakeLists.txt#L245

Nit: Link only (remove preceding `See `).

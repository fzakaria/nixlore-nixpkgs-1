From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:51:14 +0000
Message-ID: <402019.rc2197794050@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197794050
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanorpc/package.nix b/pkgs/by-name/na/nanorpc/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_EXAMPLE" true)
> +    (lib.cmakeBool "BUILD_TESTS" true)
> +    (lib.cmakeBool "NANORPC_PURE_CORE" true) # Requires Boost 1.67
> +    (lib.cmakeBool "NANORPC_WITH_SSL" false) # This option can't be enabled with NANORPC_PURE_CORE

Is there an open issue about this? If not, please make one; if so, please link it.

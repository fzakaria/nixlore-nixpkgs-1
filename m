From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:55:06 +0000
Message-ID: <402019.rc2197659389@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197659389
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +    (lib.cmakeBool "DEPTHAI_BOOTSTRAP_VCPKG" false)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "DEPTHAI_PCL_SUPPORT" true)
> +    (lib.cmakeBool "DEPTHAI_XTENSOR_SUPPORT" true)
> +    (lib.cmakeBool "DEPTHAI_XTENSOR_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_JSON_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_LIBNOP_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_MP4V2" false)

Why is this disabled? Please add a comment explaining why.

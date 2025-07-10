From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:51:32 +0000
Message-ID: <402019.rc2197651789@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197651789
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +    (lib.cmakeBool "DEPTHAI_XTENSOR_SUPPORT" true)
> +    (lib.cmakeBool "DEPTHAI_XTENSOR_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_JSON_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_LIBNOP_EXTERNAL" true)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_MP4V2" false)
> +
> +    # NOTE: Does not have CMake file under /lib
> +    (lib.cmakeBool "DEPTHAI_ENABLE_CURL" false)

Are you sure you're checking the right output? If so that seems like a packaging issue with curl.

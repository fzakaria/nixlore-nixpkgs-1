From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 09:39:36 +0000
Message-ID: <416311.rc2144627149@nixpkgs.nixlore.dev>
In-Reply-To: <416311.rc2144623882@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.rc2144623882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144627149
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    (lib.cmakeBool "DISTRIBUTOR_DEBUGINFO_AVAILABLE" true)
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +  separateDebugInfo = true;
> +  dontStrip = false;

Not important though

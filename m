From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalgebra: init at 23.08.3
Date: Mon, 04 Dec 2023 05:51:23 +0000
Message-ID: <271424.rc1413398731@nixpkgs.nixlore.dev>
In-Reply-To: <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
References: <271424@nixpkgs.nixlore.dev> <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271424#discussion_r1413398731
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalgebra.nix b/pkgs/applications/kde/kalgebra.nix
> @@ -0,0 +1,20 @@
> [...]
> +    description = "Graphing calculator";
> +    license = with lib.licenses; [ gpl2 ];
> +    maintainers = with lib.maintainers; [ ninjafb ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
> +  buildInputs = [
> +    ki18n analitza kinit kirigami2 kconfigwidgets kwidgetsaddons kio kxmlgui qtwebengine plasma-framework
> +  ];

Can you please use one single line per dependency?

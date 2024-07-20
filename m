From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applet-window-buttons6: init at 0.13.0
Date: Sat, 20 Jul 2024 15:23:29 +0000
Message-ID: <328324.rc1685468797@nixpkgs.nixlore.dev>
In-Reply-To: <328324.rc1685466939@nixpkgs.nixlore.dev>
References: <328324@nixpkgs.nixlore.dev> <328324.rc1685466939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328324#discussion_r1685468797
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/applet-window-buttons/default.nix b/pkgs/kde/third-party/applet-window-buttons/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-S7JcDPo4QDqi/RtvreFNoPKwTg14bgaFGsuGSDxs5nM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    wrapQtAppsHook

You are right.

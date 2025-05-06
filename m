From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 18:31:33 +0000
Message-ID: <401584.rc2076043061@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076035889@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076035889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076043061
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      kdePackages.qtgraphs
> +      kdePackages.qtnetworkauth
> +      kdePackages.qtstyleplugin-kvantum
> +      libre-graph-api-cpp-qt-client
> +      kdsingleapplication
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux) [
> +      kdePackages.qtwayland

oh nice, thank you :)

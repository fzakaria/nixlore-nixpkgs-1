From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Wed, 31 Jan 2024 15:02:57 +0000
Message-ID: <283560.rc1472958083@nixpkgs.nixlore.dev>
In-Reply-To: <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1472958083
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +      repo = "openfortivpn-webview";
> +      rev = version;
> +      hash = "sha256-BNotbb2pL7McBm0SQwcgEvjgS2GId4HVaxWUz/ODs6w=";
> +    };
> +  sourceRoot = "source/openfortivpn-webview-qt";
> +
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook qt6.qtwebengine qt6.qmake ];

I'd be surprised if `qtwebengine` goes here, see <https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies>

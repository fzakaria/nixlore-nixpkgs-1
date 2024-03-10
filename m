From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librum: init at 0.12.1
Date: Sun, 10 Mar 2024 08:56:32 +0000
Message-ID: <293031.rc1518796907@nixpkgs.nixlore.dev>
In-Reply-To: <293031.rc1518794978@nixpkgs.nixlore.dev>
References: <293031@nixpkgs.nixlore.dev> <293031.rc1518794978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293031#discussion_r1518796907
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librum/package.nix b/pkgs/by-name/li/librum/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt6.qttools
> +    qt6.wrapQtAppsHook
> +  ];

Is this the only way this application will appear on the launcher page? (If so, is nixpkgs missing tons of `desktopToDarwinBundle`)

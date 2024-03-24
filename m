From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 24 Mar 2024 21:35:03 +0000
Message-ID: <276937.rc1536916097@nixpkgs.nixlore.dev>
In-Reply-To: <276937.rc1536906829@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.rc1536906829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1536916097
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pyqt5
> +    pyyaml
> +    sip
> +    tkinter
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook qt5.wrapQtAppsHook ];

Thanks for catching! My first time packaging qt

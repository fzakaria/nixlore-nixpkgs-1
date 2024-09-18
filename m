From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klevernotes: init at 1.0.0
Date: Wed, 18 Sep 2024 04:19:07 +0000
Message-ID: <342645.rc1764368067@nixpkgs.nixlore.dev>
In-Reply-To: <342645.patch.64084c1de336@nixpkgs.nixlore.dev>
References: <342645@nixpkgs.nixlore.dev> <342645.patch.64084c1de336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342645#discussion_r1764368067
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/klevernotes/default.nix b/pkgs/kde/misc/klevernotes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  extraBuildInputs = [
> +    kio
> +    qtsvg
> +    qtwebengine
> +  ];
> +
> +  meta.license = [ lib.licenses.gpl3Plus ];

License is definitely not just that: https://invent.kde.org/office/klevernotes/-/tree/master/LICENSES?ref_type=heads

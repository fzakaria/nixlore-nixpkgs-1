From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.medpy: init at 0.5.0rc1
Date: Sat, 10 Feb 2024 20:09:34 +0000
Message-ID: <287569.rc1485240050@nixpkgs.nixlore.dev>
In-Reply-To: <287569.rc1485010340@nixpkgs.nixlore.dev>
References: <287569@nixpkgs.nixlore.dev> <287569.rc1485010340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287569#discussion_r1485240050
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/medpy/default.nix b/pkgs/development/python-modules/medpy/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "medpy.utilities"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Medical image processing library";
> +    homepage = "https://loli.github.io/medpy";
> +    changelog = "https://github.com/loli/medpy/releases/tag/${version}";
> +    license = licenses.gpl3;

License changed.

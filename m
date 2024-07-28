From: "ThePuzzlemaker" <ThePuzzlemaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Sun, 28 Jul 2024 02:39:22 +0000
Message-ID: <329794.rc1694047856@nixpkgs.nixlore.dev>
In-Reply-To: <329794.rc1693931113@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.rc1693931113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1694047856
X-GitHub-Login: ThePuzzlemaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      desktopName = "VATprism";
> +      exec = "vatprism";
> +      terminal = false;
> +      icon = "vatprism";
> +    })
> +  ];
> +
> +  mvnHash = "sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=";

I'm honestly not setup to build/run on aarch64-linux, but I can add this.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] brainflow: init at 5.12.1
Date: Wed, 17 Jul 2024 22:11:43 +0000
Message-ID: <328019.rc1681827669@nixpkgs.nixlore.dev>
In-Reply-To: <328019.patch.edd1a8b869d3@nixpkgs.nixlore.dev>
References: <328019@nixpkgs.nixlore.dev> <328019.patch.edd1a8b869d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328019#discussion_r1681827669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    (fetchpatch {
> +      # Fixes an incorrect use of an environment variable during the build
> +      url = "https://github.com/brainflow-dev/brainflow/commit/053b8c1253b686cbec49ab4adb47c9ee02d3f99a.patch";
> +      hash = "sha256-Pfhe1ZvMagfVAGZqeWn1uHXgwlTtkOm+gyWuvC5/Sro=";
> +    })
> +  ];
> +
> +  cmakeFlags = with lib; [

:/

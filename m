From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudcompare: creation of .desktop entry
Date: Fri, 08 Mar 2024 22:48:28 +0000
Message-ID: <293291.rc1518389442@nixpkgs.nixlore.dev>
In-Reply-To: <293291.patch.c3e7d8e3b57d@nixpkgs.nixlore.dev>
References: <293291@nixpkgs.nixlore.dev> <293291.patch.c3e7d8e3b57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293291#discussion_r1518389442
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -96,19 +99,45 @@ mkDerivation rec {
> [...]
> +      terminal = false;
> +      categories = [ "Graphics" "3DGraphics" "Viewer" ];
> +      keywords = [ "3d" "viewer" ];
> +      icon = "ccViewer";
> +    })
> +  ];
> +
>    meta = with lib; {

Could you add missing meta.mainProgram ?

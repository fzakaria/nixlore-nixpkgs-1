From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic-qt: build from Git source to avoid mutable tarball
Date: Mon, 20 May 2024 11:25:36 +0000
Message-ID: <312997.rc1606623648@nixpkgs.nixlore.dev>
In-Reply-To: <312997.rc1606121531@nixpkgs.nixlore.dev>
References: <312997@nixpkgs.nixlore.dev> <312997.rc1606121531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312997#discussion_r1606623648
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
> @@ -107,24 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
>        gimp-plugin = gimpPlugins.gmic;
>        inherit cimg gmic;
>      };
> -
> -    updateScript = writeShellScript "gmic-qt-update-script" ''

Both that and nix-update-script are specifically designed for it I guess (nix-update just usually deals with edge cases better), but I'm largely indifferent as long as there is just *something* there :)

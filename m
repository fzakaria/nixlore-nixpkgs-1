From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qidi-slicer-bin: init at 1.2.0
Date: Mon, 11 Nov 2024 16:27:11 +0000
Message-ID: <337224.rc1836926559@nixpkgs.nixlore.dev>
In-Reply-To: <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
References: <337224@nixpkgs.nixlore.dev> <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337224#discussion_r1836926559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  webkitgtk,

Please specify the version explicitly.

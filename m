From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Mon, 26 Aug 2024 01:31:54 +0000
Message-ID: <337331.rc1730502400@nixpkgs.nixlore.dev>
In-Reply-To: <337331.rc1730501000@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.rc1730501000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1730502400
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor/package.nix b/pkgs/by-name/cu/cursor/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.todesktop.com/${appKey}/cursor-0.39.6-build-240819ih4ta2fye-x86_64.AppImage";
> +    hash = "sha256-huZTzIZFAYtGRMhXGC+1sd0l2s5913QkWM+QjCtsEl0=";
> +  };
> +  appimage = appimageTools.wrapType2 { inherit version pname src; };
> +  appimageContents = appimageTools.extractType2 { inherit version pname src; };
> +in
> +stdenvNoCC.mkDerivation rec {

Done.

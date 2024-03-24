From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Sun, 24 Mar 2024 23:08:34 +0000
Message-ID: <298535.rc1536932526@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1536916891@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1536916891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1536932526
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix b/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "graphicsmagick-imagemagick-compat";
> +  inherit (graphicsmagick) version;
> +
> +  outputs = [ "out" "man" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];

Let's get back to the old links...

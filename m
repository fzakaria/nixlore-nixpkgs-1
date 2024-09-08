From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 09:14:22 +0000
Message-ID: <276662.rc1749151244@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749140960@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749140960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749151244
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  buildInputs = [ gtk3 ];
> +
> +  dependencies = [
> +    python3.pkgs.blivet
> +    python3.pkgs.pyparted
> +    python3.pkgs.pid
> +  ];

Applied and tested, thanks. (But I'm still curious how this improves the definition.)

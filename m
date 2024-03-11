From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Mon, 11 Mar 2024 17:04:33 +0000
Message-ID: <291442.rc1520095177@nixpkgs.nixlore.dev>
In-Reply-To: <291442.rc1520063287@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.rc1520063287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1520095177
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
> +
> +  buildInputs = [ libsForQt5.qtbase libusb1 ];
> +
> +  strictDeps = true;
> +
> +  dontWrapQtApps = true;

Because this is a QT5 program. Or do I need different package?

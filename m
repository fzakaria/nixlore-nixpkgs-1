From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Mon, 11 Mar 2024 17:34:06 +0000
Message-ID: <291442.rc1520143662@nixpkgs.nixlore.dev>
In-Reply-To: <291442.rc1520063287@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.rc1520063287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1520143662
X-GitHub-Login: dotlambda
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

But then we need to wrap it, don't we?

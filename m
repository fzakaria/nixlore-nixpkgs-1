From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Mon, 24 Mar 2025 21:09:39 +0000
Message-ID: <385730.rc2010930232@nixpkgs.nixlore.dev>
In-Reply-To: <385730.patch.e8598f846c64@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.patch.e8598f846c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r2010930232
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -12,6 +12,21 @@
> [...]
> +      repo = "xeus";
> +      version = "3.2.0";
> +      sha256 = "sha256-D/dJ0SHxTHJw63gHD6FRZS7O2TVZ0voIv2mQASEjLA8=";
> +    };
> +  });
> +
> +in
> +

This can now be removed, since we only use `xeus` itself in here.

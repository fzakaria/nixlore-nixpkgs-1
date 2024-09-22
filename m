From: "lgbishop" <lgbishop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammarelay-applet: init at 0.1.4
Date: Sun, 22 Sep 2024 13:53:52 +0000
Message-ID: <343679.rc1770560577@nixpkgs.nixlore.dev>
In-Reply-To: <343679.rc1770325364@nixpkgs.nixlore.dev>
References: <343679@nixpkgs.nixlore.dev> <343679.rc1770325364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343679#discussion_r1770560577
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-applet/package.nix b/pkgs/by-name/wl/wl-gammarelay-applet/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "wl-gammarelay-applet";
> +    rev = "8a0d9e6364d7445fc69c59b2f168cfec91c2fe87";
> +    sha256 = "sha256-t6bycmaquZ0IMs/WnAzkz5FnIWKIq0BTbeeoUFLeuYg=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

No reason in particular - have changed it: [https://github.com/lgbishop/nixpkgs/commit/9b2a6631388462930c9a481512c45829c4c0f117](url)

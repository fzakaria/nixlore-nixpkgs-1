From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: init at 0.2.1
Date: Mon, 29 Apr 2024 16:57:35 +0000
Message-ID: <307393.rc1583416777@nixpkgs.nixlore.dev>
In-Reply-To: <307393.patch.64cc90ed2fa6@nixpkgs.nixlore.dev>
References: <307393@nixpkgs.nixlore.dev> <307393.patch.64cc90ed2fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307393#discussion_r1583416777
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  dbus
> +}:
> +
> +let
> +  pname = "kdotool";

Can we move this into the package definition? I'm not sure if the Rust builders do `finalAttrs` but preferably that.

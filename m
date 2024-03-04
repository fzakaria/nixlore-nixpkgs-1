From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Mon, 04 Mar 2024 09:03:44 +0000
Message-ID: <292873.rc1510811343@nixpkgs.nixlore.dev>
In-Reply-To: <292873.rc1510083090@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.rc1510083090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510811343
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -1,36 +1,76 @@
> [...]
> -, rustPlatform
> -, addOpenGLRunpath
> -, cudatoolkit
> -, nvidia ? true
> +
> +, llama-cpp
> +# one of `[ null "rocm" "cuda" ]`
> +, acceleration ? null

See comment in other thread

https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510808797

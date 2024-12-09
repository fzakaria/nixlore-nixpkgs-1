From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypertimer: init at 0.2.3
Date: Mon, 09 Dec 2024 13:42:25 +0000
Message-ID: <363006.rc1876001917@nixpkgs.nixlore.dev>
In-Reply-To: <363006.rc1875171545@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev> <363006.rc1875171545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006#discussion_r1876001917
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = version;
> +    hash = "sha256-OFSl58VLjft5BO2QMo0HRYozMI+SBHB+jbVvKQPPnIY=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook

I used this [pixelorama](https://github.com/NixOS/nixpkgs/blob/9d4887eea159c7bb18b8ff7ed0a84b25b6f9ebae/pkgs/by-name/pi/pixelorama/package.nix) as the starting point for this package.

I'll try the `env.NIXLDFLAGS` that you mentioned. 👍

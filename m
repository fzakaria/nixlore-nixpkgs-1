From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Mon, 25 Mar 2024 20:06:48 +0000
Message-ID: <298048.rc1538170906@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1538170906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    platforms = [
> +      "i686-linux"
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "riscv-linux"
> +    ];

Isn't this just platforms.linux?

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboqs-rust: init at 0.10.1
Date: Mon, 14 Apr 2025 18:34:56 +0000
Message-ID: <398124.rc2042704467@nixpkgs.nixlore.dev>
In-Reply-To: <398124.patch.f4c2e7519c28@nixpkgs.nixlore.dev>
References: <398124@nixpkgs.nixlore.dev> <398124.patch.f4c2e7519c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398124#discussion_r2042704467
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboqs-rust/package.nix b/pkgs/by-name/li/liboqs-rust/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +       echo "Installed libraries:"
> +       ls -l $out/lib
> +       echo "Installed development files:"
> +       ls -l $dev
> +
> +       runHook postInstall
> +  '';

This just installs a bunch of debug junk with references to the temporary builddir.

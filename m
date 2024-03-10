From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librum: init at 0.12.1
Date: Sun, 10 Mar 2024 10:20:53 +0000
Message-ID: <293031.rc1518813118@nixpkgs.nixlore.dev>
In-Reply-To: <293031.patch.f29ad97367d2@nixpkgs.nixlore.dev>
References: <293031@nixpkgs.nixlore.dev> <293031.patch.f29ad97367d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293031#discussion_r1518813118
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librum/package.nix b/pkgs/by-name/li/librum/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  buildInputs = [
> +    qt6.qtbase
> +    qt6.qtsvg
> +  ] ++ lib.optionals stdenv.isLinux [
> +    qt6.qtwayland
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    desktopToDarwinBundle

It's nativeBuildInputs.

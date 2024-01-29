From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:43:16 +0000
Message-ID: <277661.rc1470114731@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1470103151@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1470103151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470114731
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +, kmod
> +, lib
> +, python3
> +, toybox
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "handheld-daemon";
> +  version = "1.1.0";

That said feel free to introduce this at 1.1.0 and just update it in a followup PR, and feel free to request a review from me explicitly :)

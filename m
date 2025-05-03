From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: init at 1.0.1
Date: Sat, 03 May 2025 21:48:05 +0000
Message-ID: <402192.rc2072472060@nixpkgs.nixlore.dev>
In-Reply-To: <402192.rc2072471396@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev> <402192.rc2072471396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192#discussion_r2072472060
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  python3Packages,

`Function called without required argument "buildPythonApplication"` you sure this is right?

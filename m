From: "Emiliaaah" <Emiliaaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 15:22:26 +0000
Message-ID: <404038.rc2072643871@nixpkgs.nixlore.dev>
In-Reply-To: <404038.rc2072596715@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.rc2072596715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072643871
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "finalmouse-udev-rules";
> +  version = "unstable-2025-05-04";

That makes a lot of sense, thanks for explaining!

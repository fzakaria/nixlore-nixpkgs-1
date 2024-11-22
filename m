From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualisys-cpp-sdk: init at 2024.2
Date: Fri, 22 Nov 2024 11:09:46 +0000
Message-ID: <354254.rc1853747000@nixpkgs.nixlore.dev>
In-Reply-To: <354254.patch.5d7e1d70fc6c@nixpkgs.nixlore.dev>
References: <354254@nixpkgs.nixlore.dev> <354254.patch.5d7e1d70fc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354254#discussion_r1853747000
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qualisys-cpp-sdk/package.nix b/pkgs/by-name/qu/qualisys-cpp-sdk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchpatch,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "qualisys-cpp-sdk";
> +  version = "2024.2";

How does this version relate to `refs/tags/rt_protocol_1.25`?

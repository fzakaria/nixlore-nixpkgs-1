From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Mon, 22 Apr 2024 23:21:28 +0000
Message-ID: <306077.rc1575455807@nixpkgs.nixlore.dev>
In-Reply-To: <306077.rc1575206740@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev> <306077.rc1575206740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#discussion_r1575455807
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ andrewrk ] ++ lib.teams.zig.members;
>      mainProgram = "zig";
> +    broken = stdenv.isDarwin && (lib.versionOlder finalAttrs.version "0.12.0");

Please do it.

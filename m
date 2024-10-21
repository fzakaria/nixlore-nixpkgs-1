From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: properly build with new meson build files
Date: Mon, 21 Oct 2024 09:01:47 +0000
Message-ID: <350153.rc1808376593@nixpkgs.nixlore.dev>
In-Reply-To: <350153.patch.853015057fa0@nixpkgs.nixlore.dev>
References: <350153@nixpkgs.nixlore.dev> <350153.patch.853015057fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350153#discussion_r1808376593
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
> @@ -23,13 +25,13 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs .
>      substituteInPlace src/Makefile.am --replace-fail /bin/echo echo

Now dead code, presumably.

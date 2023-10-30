From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: add missing runtime dependency cffi
Date: Mon, 30 Oct 2023 06:55:23 +0000
Message-ID: <263561.rc1375743000@nixpkgs.nixlore.dev>
In-Reply-To: <263561.rc1375270605@nixpkgs.nixlore.dev>
References: <263561@nixpkgs.nixlore.dev> <263561.rc1375270605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263561#discussion_r1375743000
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notmuch2/default.nix b/pkgs/development/python-modules/notmuch2/default.nix
> @@ -19,6 +19,8 @@ buildPythonPackage {
>      python notmuch cffi

Done

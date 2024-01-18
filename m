From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-folders: init at unstable-2023-03-18
Date: Thu, 18 Jan 2024 20:16:46 +0000
Message-ID: <280975.rc1457936146@nixpkgs.nixlore.dev>
In-Reply-To: <280975.rc1457923722@nixpkgs.nixlore.dev>
References: <280975@nixpkgs.nixlore.dev> <280975.rc1457923722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280975#discussion_r1457936146
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/sweet-folders/default.nix b/pkgs/data/icons/sweet-folders/default.nix
> @@ -0,0 +1,33 @@
> +{ lib

Everything is moving towards `by-name` these days. There's the [RFC 140](https://github.com/NixOS/rfcs/pull/140) and [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) which gives some more details, but the gist of it is this:

- New packages should go to `by-name/<first two letters of package name>/<package>/package.nix`
- It will then get automatically included, without you having to edit `pkgs/top-level/all-packages.nix` (with some exceptions)

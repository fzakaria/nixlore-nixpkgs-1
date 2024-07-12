From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yggdrasil-jumper: init at 0.3.1
Date: Fri, 12 Jul 2024 19:02:35 +0000
Message-ID: <321098.rc1676352377@nixpkgs.nixlore.dev>
In-Reply-To: <321098.patch.1a8fcb1cd855@nixpkgs.nixlore.dev>
References: <321098@nixpkgs.nixlore.dev> <321098.patch.1a8fcb1cd855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321098#discussion_r1676352377
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil-jumper/package.nix b/pkgs/by-name/yg/yggdrasil-jumper/package.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, stdenv

You can remove unused arguments.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Sun, 25 Feb 2024 21:20:46 +0000
Message-ID: <291422.rc1501899839@nixpkgs.nixlore.dev>
In-Reply-To: <291422.r1899752432@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.r1899752432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1501899839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/httpy-cli/default.nix b/pkgs/applications/networking/httpy-cli/default.nix
> @@ -0,0 +1,29 @@
> +{ lib

Move this file to `pkgs/by-name/ht/httpy-cli/package.nix`.

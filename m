From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Sat, 03 Aug 2024 17:15:44 +0000
Message-ID: <323927.rc1702849382@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1702737328@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1702737328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1702849382
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, python3

Just to make sure I understand, you're suggesting I move all packages imports to the top? Should I do the same for `.../aider/package.nix`?

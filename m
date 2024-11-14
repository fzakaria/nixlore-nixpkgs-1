From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildir-rank-addr: init at 1.3.0
Date: Thu, 14 Nov 2024 16:50:05 +0000
Message-ID: <280334.rc1842578313@nixpkgs.nixlore.dev>
In-Reply-To: <280334.patch.1211f5b202a1@nixpkgs.nixlore.dev>
References: <280334@nixpkgs.nixlore.dev> <280334.patch.1211f5b202a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280334#discussion_r1842578313
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildGoModule

Please format with the new formatter

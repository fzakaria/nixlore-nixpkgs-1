From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Mon, 11 Nov 2024 16:04:03 +0000
Message-ID: <273532.rc1836895446@nixpkgs.nixlore.dev>
In-Reply-To: <273532.patch.134c875971b9@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev> <273532.patch.134c875971b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#discussion_r1836895446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/logseq-webapp.nix b/nixos/tests/logseq-webapp.nix
> @@ -0,0 +1,23 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +

Please format with the new formatter

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entropy: init at 1.0.7
Date: Sun, 17 Nov 2024 17:30:42 +0000
Message-ID: <317517.rc1845545163@nixpkgs.nixlore.dev>
In-Reply-To: <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
References: <317517@nixpkgs.nixlore.dev> <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317517#discussion_r1845545163
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entropy/package.nix b/pkgs/by-name/en/entropy/package.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildGoModule

Please format with the new formatter.

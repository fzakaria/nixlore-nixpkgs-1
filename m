From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Mon, 09 Dec 2024 19:40:52 +0000
Message-ID: <351933.rc1876611079@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1876611079
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix

Can you ensure this package is reproducible with `nix-build -A marytts --check`, and add [`stripJavaArchivesHook`](https://nixos.org/manual/nixpkgs/unstable/#sec-language-java) if it is not?

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Tue, 24 Jun 2025 10:11:04 +0000
Message-ID: <419494.rc2163537040@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.2be4bce69207@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.2be4bce69207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2163537040
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsym/default.nix b/pkgs/tools/misc/dsym/default.nix

Move the recipe to `pkgs/by-name`, all standalone apps are now supposed to be added only there

From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brill: init at 4.000.073
Date: Tue, 21 Nov 2023 06:51:29 +0000
Message-ID: <267038.rc1400097398@nixpkgs.nixlore.dev>
In-Reply-To: <267038.r1741224402@nixpkgs.nixlore.dev>
References: <267038@nixpkgs.nixlore.dev> <267038.r1741224402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267038#discussion_r1400097398
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/brill/default.nix b/pkgs/data/fonts/brill/default.nix

You have now included this file twice. Please delete this version and keep the one under `pkgs/by-name`.

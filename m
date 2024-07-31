From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: init at 0.1.11
Date: Wed, 31 Jul 2024 11:54:37 +0000
Message-ID: <316209.rc1698382795@nixpkgs.nixlore.dev>
In-Reply-To: <316209.patch.df91ddb5d377@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev> <316209.patch.df91ddb5d377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209#discussion_r1698382795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Do all of those new packages have scripts which are often used on their own? Why do they then not have meta.mainProgram?

From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Wed, 02 Oct 2024 10:55:39 +0000
Message-ID: <345140.c2388358959@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2388358959
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So with `nix-shell --pure` BLAS is the system one? And it’s from the nix store without `--pure`? I would expect the opposite

yes. actually it is in both pure and impure casess not from the nix store
https://github.com/user-attachments/assets/fc10cb1d-5a2e-4a71-9c39-da15dba7c83f

maybe its because of something in the .dmg?, but i have no clue

From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Tue, 17 Sep 2024 14:54:40 +0000
Message-ID: <341746.r2310017771@nixpkgs.nixlore.dev>
In-Reply-To: <341746@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#pullrequestreview-2310017771
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, now the importer works correctly.

Overriding the main firefly package with the env-var also fixes the Problem there.
`services.firefly-iii.package = pkgs.firefly-iii.overrideAttrs { env.COMPOSER_MIRROR_PATH_REPOS = "1"; };`

Reviewed-by: MinerSebas <MinerSebas@users.noreply.github.com>

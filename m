From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dash: 2.18.2 -> 3.0.0
Date: Sun, 23 Mar 2025 18:04:39 +0000
Message-ID: <392456.c2746344921@nixpkgs.nixlore.dev>
In-Reply-To: <392456@nixpkgs.nixlore.dev>
References: <392456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392456#issuecomment-2746344921
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this broke `das`.
Consider adding `"dash"` to `pythonRelaxDeps` in `pkgs/by-name/da/das/package.nix`.

Otherwise, LGTM.

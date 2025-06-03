From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-final -> 2025.20250603
Date: Tue, 03 Jun 2025 11:23:17 +0000
Message-ID: <413558.c2934775810@nixpkgs.nixlore.dev>
In-Reply-To: <413558@nixpkgs.nixlore.dev>
References: <413558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413558#issuecomment-2934775810
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like if I format `tlpdb.nix` then the format check in CI fails and if I don't format it, then the `tests.texlive.tlpdbNix` test fails.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-cli: use `v${version}` for version (fixes bug in version checking)
Date: Tue, 09 Jan 2024 13:42:04 +0000
Message-ID: <275929.c1883071480@nixpkgs.nixlore.dev>
In-Reply-To: <275929@nixpkgs.nixlore.dev>
References: <275929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275929#issuecomment-1883071480
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @mveytsman can you fix the test? You can test by running `nix-build -A copilot-cli.tests`.

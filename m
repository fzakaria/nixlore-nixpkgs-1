From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --override-input is incorrectly passed
Date: Mon, 20 Jan 2025 00:47:22 +0000
Message-ID: <375174.c2601113456@nixpkgs.nixlore.dev>
In-Reply-To: <375174@nixpkgs.nixlore.dev>
References: <375174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375174#issuecomment-2601113456
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh yeah, i tested against master but forgot `--` after my `nix run` so it still errored but differently
on running the correct command all works

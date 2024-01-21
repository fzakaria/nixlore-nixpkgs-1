From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Sun, 21 Jan 2024 00:32:34 +0000
Message-ID: <282448.c1902462555@nixpkgs.nixlore.dev>
In-Reply-To: <282448@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#issuecomment-1902462555
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the pkgs/by-name check did get confused because the line in `all-packages.nix` was modified. But the package was _not_ in `by-name/...` before.

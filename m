From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Wed, 19 Nov 2025 15:05:56 +0000
Message-ID: <366991.c3553223844@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3553223844
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just set `always-allow-substitutes = true` in your CI nix.conf: https://nix.dev/manual/nix/latest/command-ref/conf-file.html#conf-always-allow-substitutes

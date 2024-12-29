From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Sun, 29 Dec 2024 03:40:27 +0000
Message-ID: <360844.c2564601227@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#issuecomment-2564601227
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `jellyseerr` needs `nodejs_20`, which is strange because it has always built okay on my machine with just `nodejs` (`nix-build -A jellyseerr`). Maybe the `nodejs` pointer changed to `nodejs_22` after the PR was opened?

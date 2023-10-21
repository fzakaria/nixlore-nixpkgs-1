From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dave 0.5.0 and mark as unmaintained
Date: Sat, 21 Oct 2023 22:13:46 +0000
Message-ID: <262563.c1773934183@nixpkgs.nixlore.dev>
In-Reply-To: <262563@nixpkgs.nixlore.dev>
References: <262563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262563#issuecomment-1773934183
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just drop the package and add a line to `aliases.nix`? There isn't a single line of `lib.warn` in `all-packages.nix`.

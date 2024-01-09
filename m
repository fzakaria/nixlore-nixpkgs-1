From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix patch hash
Date: Tue, 09 Jan 2024 13:34:20 +0000
Message-ID: <279798.r1811162142@nixpkgs.nixlore.dev>
In-Reply-To: <279798@nixpkgs.nixlore.dev>
References: <279798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279798#pullrequestreview-1811162142
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All the patches can be fetched now (tested with `nix-build -A tbb.patches --no-link --check`). `tbb` builds on x86_64-linux.

@ofborg build tbb

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.*: fix formatting
Date: Sun, 22 Jun 2025 09:35:15 +0000
Message-ID: <418179.c2994076825@nixpkgs.nixlore.dev>
In-Reply-To: <418179@nixpkgs.nixlore.dev>
References: <418179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418179#issuecomment-2994076825
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use of `Le` comparison introduced potential `builtins.sort` instability. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/418946

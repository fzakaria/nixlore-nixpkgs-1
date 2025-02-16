From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2024.09.05 -> 2025.03.25
Date: Sun, 16 Feb 2025 16:49:57 +0000
Message-ID: <374917.c2661520775@nixpkgs.nixlore.dev>
In-Reply-To: <374917@nixpkgs.nixlore.dev>
References: <374917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374917#issuecomment-2661520775
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I could move the Z3 4.8 compile with patches into the F* derivation. Long term, we're getting rid of Z3 4.8 in nixpkgs since F* is the only thing that depends on it.

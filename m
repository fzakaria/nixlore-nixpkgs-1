From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Sun, 29 Jun 2025 22:29:17 +0000
Message-ID: <420469.c3017204849@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3017204849
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. That is a subtle difference. I wonder if something like `builtins.tryEval libredirect` would help, then - as in, we try adding that LD_PRELOAD as a best-effort. Happy to review a fix that tries that or something similar.

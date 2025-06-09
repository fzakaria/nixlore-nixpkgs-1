From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 07:31:31 +0000
Message-ID: <415209.c2954936652@nixpkgs.nixlore.dev>
In-Reply-To: <415209@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#issuecomment-2954936652
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should work now, forgot to remove the verbose `clang --version` in buildPhase, but should be fixed in the next commit.

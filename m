From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Internal compiler error (Segmentation fault) in GCC when building z3, qtwebengine
Date: Sun, 17 Nov 2024 04:56:24 +0000
Message-ID: <355935.c2480926233@nixpkgs.nixlore.dev>
In-Reply-To: <355935@nixpkgs.nixlore.dev>
References: <355935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355935#issuecomment-2480926233
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a race condition in GCC. We were unable to reproduce it in https://github.com/NixOS/nixpkgs/pull/327052 eventually.

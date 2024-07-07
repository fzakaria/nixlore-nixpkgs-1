From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix hash
Date: Sun, 07 Jul 2024 18:17:08 +0000
Message-ID: <325267.r2161902775@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267#pullrequestreview-2161902775
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this still uses the bundled OpenSSL version in `edk2.mkDerivation`.  I gave it a try, and added a custom `updateScript`: https://github.com/mjoerg/nixpkgs/commit/edk2-fix-hash/

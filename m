From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.5 -> 1.11.6
Date: Sun, 20 Jul 2025 18:48:36 +0000
Message-ID: <424505.c3094702660@nixpkgs.nixlore.dev>
In-Reply-To: <424505@nixpkgs.nixlore.dev>
References: <424505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424505#issuecomment-3094702660
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it help if you additionally add `OPENBLAS_TARGET_ARCH=NEHALEM` (or `ZEN`, I guess) to `makeFlags`?

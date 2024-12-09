From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 24.06.3 -> 24.11
Date: Mon, 09 Dec 2024 01:47:22 +0000
Message-ID: <361951.r2487450532@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951#pullrequestreview-2487450532
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchCargoVendor` so we don't have to vendor the lock file.

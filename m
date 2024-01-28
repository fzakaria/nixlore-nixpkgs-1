From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2023.02.27.00 -> 2024.01.29.00
Date: Sun, 28 Jan 2024 21:46:46 +0000
Message-ID: <282958.c1913731967@nixpkgs.nixlore.dev>
In-Reply-To: <282958@nixpkgs.nixlore.dev>
References: <282958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282958#issuecomment-1913731967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to be switched to `darwin.apple_sdk_11_0` to avoid `__DARWIN_ALIGN32` causing non-constexpr'able dynamic casts.

From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kornia-rs: use fetchCargoVendor
Date: Sat, 22 Mar 2025 11:03:08 +0000
Message-ID: <391871.c2745212639@nixpkgs.nixlore.dev>
In-Reply-To: <391871@nixpkgs.nixlore.dev>
References: <391871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391871#issuecomment-2745212639
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I recall the project depended on a different project in the same source tree which didn't work at the time, so I had to patch it to get that dependency from crates instead. Maybe dependencies from source got fixed since then.

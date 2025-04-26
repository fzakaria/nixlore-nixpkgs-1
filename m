From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tbb: 2020_3 -> 2021_11
Date: Sat, 26 Apr 2025 04:31:40 +0000
Message-ID: <392675.c2831832885@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675#issuecomment-2831832885
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`embree2` was introduced in #42334 as a dependency of `luxcorerender`. Since `luxcorerender` was dropped in #236434, `embree2` is [no longer used in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+embree2&type=code), so it may now be safe to remove it.

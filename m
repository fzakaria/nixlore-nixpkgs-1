From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.32.52 -> 2.32.54
Date: Wed, 02 Apr 2025 00:05:27 +0000
Message-ID: <395227.r2734269036@nixpkgs.nixlore.dev>
In-Reply-To: <395227@nixpkgs.nixlore.dev>
References: <395227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395227#pullrequestreview-2734269036
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog states that `sdl2_compat.pc` has been renamed to `sdl2-compat.pc`, the package will need to be adjusted for this.

Edit: Also this requires https://github.com/NixOS/nixpkgs/pull/395231 since they raised the SDL3 version requirement.

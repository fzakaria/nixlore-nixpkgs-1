From: "kallisti-dev" <kallisti-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.1 -> 0.9.2
Date: Sun, 19 Jan 2025 00:59:45 +0000
Message-ID: <374335.c2600373849@nixpkgs.nixlore.dev>
In-Reply-To: <374335@nixpkgs.nixlore.dev>
References: <374335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2600373849
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same error as @DontEatOreo above https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2599120743

Setting `checkFlags = []` in an overlay fixed the build for me.

See https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600373030

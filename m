From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded-14: init at 14.2.rel1
Date: Mon, 13 Jan 2025 22:36:28 +0000
Message-ID: <373531.c2588369923@nixpkgs.nixlore.dev>
In-Reply-To: <373531@nixpkgs.nixlore.dev>
References: <373531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373531#issuecomment-2588369923
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prtzl pinging since it seems like you're maintaining `gcc-arm-embedded`. Two things I'm noticing:
1. Issue with `patchelf`
2. Potential issue with finding `libzstd` when invoking compile. I can add `zstd` to the inputs and `makeLibraryPath`, but I'm not sure if that's the correct solution

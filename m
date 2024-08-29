From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Thu, 29 Aug 2024 11:57:04 +0000
Message-ID: <338152.c2317439944@nixpkgs.nixlore.dev>
In-Reply-To: <338152@nixpkgs.nixlore.dev>
References: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152#issuecomment-2317439944
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note - I also have a flake that uses nixpkgs with `crossSystem.config` set to `x86-w64-mingw32` and have the same issue.

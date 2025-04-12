From: "rsmyth-ecmi" <rsmyth-ecmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sat, 12 Apr 2025 20:32:33 +0000
Message-ID: <385908.c2799029142@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2799029142
X-GitHub-Login: rsmyth-ecmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really need multilib configs to work with cross-compilation. But they are apparently broken (#380325). I am able to use `arm-embedded-nano` at work fine though as long as I pass `-mthumb -mcpu=cortex-m0 -march=armv6-m`. Well at least it builds, I haven't actually flashed it yet to a board to verify it works properly. But I would expect it to complain if it didn't.

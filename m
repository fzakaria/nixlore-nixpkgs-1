From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 05:07:34 +0000
Message-ID: <341087.c2345283873@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2345283873
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, there could be easier options to enable individual architectures, as I did in my PR. My nix-based homebrew OS bootstrapper makes use of that. This would allow building for x86_32 without hostPlatform being x86_32, which is a legitimate use case. E.g. one could want to boot a homebrew kernel booted by x86_32 BIOS limine but switches to long mode itself, so one would want to target x86_64 for most packages but also be able to build x86_32 limine, and it would be much easier to build all-except-one targets.

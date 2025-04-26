From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 21:02:56 +0000
Message-ID: <402066.c2832614827@nixpkgs.nixlore.dev>
In-Reply-To: <402066@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#issuecomment-2832614827
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocksndiamonds builds for me both on master and on this PR, on both x86-64 and aarch64. I guess `nixpkgs-review` was just drunk

`rocksndiamonds` also fails when crosscompiling (both x86_64 -> aarch64 and other way round), with `Makefile:98: *** SDL2 library not found.  Stop.`, so there is SDL issues here - but that is a different PR, i can look into that tomorrow.

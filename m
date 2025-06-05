From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.2.14 -> 3.2.16
Date: Thu, 05 Jun 2025 08:38:28 +0000
Message-ID: <414169.c2943264270@nixpkgs.nixlore.dev>
In-Reply-To: <414169@nixpkgs.nixlore.dev>
References: <414169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414169#issuecomment-2943264270
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of android changes i wanted to build `pkgsCross.aarch64-android.sdl3`, but that is broken very deep down at elfutils and compiler-rt, so i won't bother.

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.loongarch64-multiplatform: init
Date: Tue, 27 May 2025 14:20:17 +0000
Message-ID: <402689.c2912701994@nixpkgs.nixlore.dev>
In-Reply-To: <402689@nixpkgs.nixlore.dev>
References: <402689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402689#issuecomment-2912701994
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the kernel on a Loongson chip, but no problem with cross, one should be able to build `pkgsCross.loongarch64-linux.linuxPackages_latest.kernel` on x86_64-linux with the PR applied.

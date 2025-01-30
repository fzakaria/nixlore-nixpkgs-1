From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-hall: fix cross build
Date: Thu, 30 Jan 2025 21:27:37 +0000
Message-ID: <377762.c2625631972@nixpkgs.nixlore.dev>
In-Reply-To: <377762@nixpkgs.nixlore.dev>
References: <377762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377762#issuecomment-2625631972
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What platform you are trying to cross compile for?
> 
> I've tried `pkgsCross.aarch64-multiplatform.guile-hall` and `pkgsCross.riscv64.guile-hall` on x86_64-linux, both fail the same way

Yes, I've managed to reproduce it on x86_64-linux.

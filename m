From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-runtime is still using gcc, is about to become broken by gcc13
Date: Sun, 03 Dec 2023 23:26:12 +0000
Message-ID: <271943.c1837636374@nixpkgs.nixlore.dev>
In-Reply-To: <271943@nixpkgs.nixlore.dev>
References: <271943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271943#issuecomment-1837636374
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I'm aware.

Ah, that's actually somewhat of a relief.  At least the problem is known.

Log is attached.  I'm happy to test fixes; I have plenty of compute.  After the new year I will be working on making the buildfarm available to other projects; you'll be on the shortlist if you're interested.
[8q1vy1pyk4079vjq3pfqkjmffdvksif2-rocm-llvm-runtimes-5.7.1.drv.log.gz](https://github.com/NixOS/nixpkgs/files/13540542/8q1vy1pyk4079vjq3pfqkjmffdvksif2-rocm-llvm-runtimes-5.7.1.drv.log.gz)

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 05 Jan 2025 22:04:50 +0000
Message-ID: <371240.c2571765448@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2571765448
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s unfortunate. I don’t mind merging this patch for now, but I’m worried about being stuck with something upstream has decided against forever, especially if it might be something about our environment that’s causing the issue. Do you feel up to replying to one of the threads upstream to point out that it doesn’t fix things for you? We could at least track discussion there to hopefully eventually be able to drop it.

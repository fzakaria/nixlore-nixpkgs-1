From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] flac: don't depend on pandoc for riscv64
Date: Tue, 29 Apr 2025 22:18:08 +0000
Message-ID: <399447.c2840364119@nixpkgs.nixlore.dev>
In-Reply-To: <399447@nixpkgs.nixlore.dev>
References: <399447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399447#issuecomment-2840364119
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also needing a similar patch for loongarch64-linux (at least for `flac`, `gssdp_1_6`, `nuspell` and `python312Packages.sphinx-issues`).  It would indeed be nice if we have a flag like `enableManPages` here.

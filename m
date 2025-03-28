From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` (`jemallocator`) C toolchain / compilation issues
Date: Fri, 28 Mar 2025 17:50:14 +0000
Message-ID: <370494.c2762047185@nixpkgs.nixlore.dev>
In-Reply-To: <370494@nixpkgs.nixlore.dev>
References: <370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370494#issuecomment-2762047185
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option for tikv-jemalloc-sys: pull rust-jemalloc-sys into `buildInputs`, which has a setup hook to set `JEMALLOC_OVERRIDE` and disable the vendored jemalloc entirely.

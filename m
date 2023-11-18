From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf list broken after update
Date: Sat, 18 Nov 2023 18:15:46 +0000
Message-ID: <267993.c1817587713@nixpkgs.nixlore.dev>
In-Reply-To: <267993@nixpkgs.nixlore.dev>
References: <267993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267993#issuecomment-1817587713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get a gacktrace from `perf` crash? Should be a matter of running `gdb --args perf list` and typing `bt` in `gdb` session.

I wonder if it's related to `libpfm` dependency added a while ago in https://github.com/NixOS/nixpkgs/pull/250180

From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build against an older libc, keep the newest in the runtime closure
Date: Sun, 28 Dec 2025 02:58:23 +0000
Message-ID: <303405.c3694400965@nixpkgs.nixlore.dev>
In-Reply-To: <303405@nixpkgs.nixlore.dev>
References: <303405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303405#issuecomment-3694400965
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option would be to use Zig as the C/C++ compiler. Zig supports targeting specific glibc versions. [Zicross](https://github.com/flyx/Zicross) has some prior art.

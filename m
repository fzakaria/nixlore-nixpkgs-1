From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build against an older libc, keep the newest in the runtime closure
Date: Fri, 02 Jan 2026 14:30:26 +0000
Message-ID: <303405.c3705476377@nixpkgs.nixlore.dev>
In-Reply-To: <303405@nixpkgs.nixlore.dev>
References: <303405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303405#issuecomment-3705476377
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibc` doesn't support that, but Zig's toolchain has patches to glibc headers that enable it. It could be possible to use Zig's patched glibc headers directly without actually using Zig's toolchain. But that would be further off-the-beaten-path.

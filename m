From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.python3 (aarch64-darwin)
Date: Fri, 02 May 2025 21:54:58 +0000
Message-ID: <385670.c2848182580@nixpkgs.nixlore.dev>
In-Reply-To: <385670@nixpkgs.nixlore.dev>
References: <385670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385670#issuecomment-2848182580
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if -static is being passed, which is only to be used for compiling the kernel on macOS.

It is. I tried to fix Python static when I worked on the SDK stuff last fall, but it failed later in the build.

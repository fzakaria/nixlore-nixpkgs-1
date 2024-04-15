From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Mon, 15 Apr 2024 22:24:13 +0000
Message-ID: <300797.c2057912164@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2057912164
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind reporting any other inconveniences that you may be suffering or patching in the Linux man-pages, and which you'd like to be fixed upstream?

Simple Makefiles are not actually simple. This is a pretty big inconvenience. :)

> Also, would you mind reporting a bug to your install(1) vendor? I don't think I'm doing anything unreasonable by installing /dev/stdin.

Not all the world's a cookie-cutter GNU/Linux. Why do you think it's a bug?

Note this error message comes from GNU coreutils, not Apple.

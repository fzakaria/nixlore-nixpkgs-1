From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 18:38:45 +0000
Message-ID: <401554.c2832515973@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832515973
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting - does that just mean the nvidia integration doesn't work on nouveau? But switching off at build time for a driver i select at runtime seems silly...

I think it _should_ work, but there's just a bug in mangohud. I suggest reverting to the changes you had before including hwloc, since that fixes cross compiling, and we can merge that.

Then an issue should be opened upstream.

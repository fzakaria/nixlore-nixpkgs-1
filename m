From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Sat, 11 Nov 2023 17:31:27 +0000
Message-ID: <266355.c1806872371@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806872371
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I just set js8call with your hacked package for hamlib_4 support and it works the same as wsjtx so using fake it for now solves my problem. So the issue isn't with wsjtx or js8call rather within hamlib flrig.c.

Super dumb, I've always used true split.

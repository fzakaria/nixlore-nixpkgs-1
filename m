From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Fri, 02 Feb 2024 21:24:58 +0000
Message-ID: <285232.c1924721443@nixpkgs.nixlore.dev>
In-Reply-To: <285232@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#issuecomment-1924721443
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with the newest commit, still segfaulting. Here's the output of `strace -o output.txt results/celeste64/bin/Celeste64`:
[output.txt](https://github.com/NixOS/nixpkgs/files/14145597/output.txt). Do you see anything?

If this doesn't seem packaging related I'm happy to stop this here and take it upstream.

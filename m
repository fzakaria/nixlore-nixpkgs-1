From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Mon, 26 Feb 2024 16:28:39 +0000
Message-ID: <262000.c1964578725@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1964578725
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reliably reproduce hangs across variety of Intel and AMD CPUs. With a timeout of 15 minutes both with and without xdist I see for example `tests/debugpy/test_args.py::test_args[attach_pid-program] ` hang.

https://gist.github.com/mweinelt/1d89eca9f13f6c8d2b0d5f42606592fb

From: "skvadrik" <skvadrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.1 -> 4.0.1
Date: Sun, 19 Jan 2025 15:39:51 +0000
Message-ID: <357342.c2600915356@nixpkgs.nixlore.dev>
In-Reply-To: <357342@nixpkgs.nixlore.dev>
References: <357342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357342#issuecomment-2600915356
X-GitHub-Login: skvadrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To verify my words you can run with the previous re2c version passing -W option, you should see the same warnings.

I just checked it myself on [this file](https://github.com/php/php-src/blob/b8ee4c2b19bb6c79b6e6e8f46dc95aedb2a73655/sapi/phpdbg/phpdbg_lexer.l#L4) from the warning message above and I confirm that re2c-4.0.2 and re2c-3.1 with `-W` produce the same output. Looking at the source code, it's a bug in php that should be reported (if not, the generated code may have undefined behavior on some inputs). I'm happy to help fixing it, but I believe further analysis belongs on the php bugtracker.

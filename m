From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Mon, 04 Nov 2024 10:12:19 +0000
Message-ID: <323256.c2454296115@nixpkgs.nixlore.dev>
In-Reply-To: <323256@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#issuecomment-2454296115
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drop the `--with-manual` configure flag and `graphviz-nox` and `ghostscript_headless` dependencies and your derivation should build fine (at least it did for me locally).

OK OK, I haven't noticed you have even removed the commented `#--with-manual` `./configure` flag...

> If there is a sensible place for a derivation to install PDF manuals for software we can configure the build to install the existing PDF to that location, but I don't even know where that would be.

PDF docs are not that common, but I'd go for `$out/share/doc/sile/manual.pdf`. Is there a `./configure` flag that can tell the generated `Makefile` where to install it?

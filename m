From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 5.70 prints blank pages for Canon MF743CDW
Date: Wed, 08 May 2024 02:55:46 +0000
Message-ID: <310013.c2099645354@nixpkgs.nixlore.dev>
In-Reply-To: <310013@nixpkgs.nixlore.dev>
References: <310013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310013#issuecomment-2099645354
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried setting enable dontStrip and separateDebugInfo, but the package uses a builtin set of scripts to compile, and these values seem to have no effect.

As such, when I try to use gdb, I have no useful symbols and can't figure out what's going wrong.  strace hasn't been helpful either...

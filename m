From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Fri, 27 Feb 2026 15:12:08 +0000
Message-ID: <270763.c3973466445@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-3973466445
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned it up a bit:

- remove unused patch
- remove `--bindir`, it's already set by the setup-hook
- dev and lib outputs still don't depend on gtk
- made myself maintainer
- set license to both mit and gpl2 because the library is MIT and the utils are GPLv2
- rebase on laster master

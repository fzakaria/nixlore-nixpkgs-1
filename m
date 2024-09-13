From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-edit: init at 0-unstable-2024-09-01
Date: Fri, 13 Sep 2024 11:50:28 +0000
Message-ID: <338767.c2348770071@nixpkgs.nixlore.dev>
In-Reply-To: <338767@nixpkgs.nixlore.dev>
References: <338767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338767#issuecomment-2348770071
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff & build lgtm.

There is an instersting line in README:
> WARNING: DO NOT EDIT YOUR PRECIOUS FILES WITH THIS EDITOR!!

Running in nixos x86_64-linux seems fine, but from ubuntu I get SIGSEGV on `nix run github:Aleksanaa/nixpkgs/c-edit#c-edit -- CONTRIBUTING.md` and SIGABRT when starting TUI then file -> open.

This is not blocker for me.

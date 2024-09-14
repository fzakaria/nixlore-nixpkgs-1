From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Sat, 14 Sep 2024 02:28:39 +0000
Message-ID: <341656.c2350792511@nixpkgs.nixlore.dev>
In-Reply-To: <341656@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#issuecomment-2350792511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some changes touch the `make-emacs` code.
> 
> I skimmed through the third commit "[wip] emacs30: init" and it seems factoring out changes about `--replace-fail` into another PR targeting staging is enough to avoid the massive rebuilds of this PR.

As I have  reading about, some of these replacements are useless, since `/bin/pwd` never appears.

I will factor it later, I will sleep now.

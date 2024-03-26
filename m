From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgcc
Date: Tue, 26 Mar 2024 22:59:52 +0000
Message-ID: <299240.c2021608297@nixpkgs.nixlore.dev>
In-Reply-To: <299240@nixpkgs.nixlore.dev>
References: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240#issuecomment-2021608297
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at your logs this is a bit strange: `xgcc> make[2]: *** [Makefile:2503: s-automata] Error 137`

Did you have enough RAM available when building it? It looks like the process might have been OOM killed.

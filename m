From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: fix cross compilation
Date: Wed, 30 Oct 2024 20:10:49 +0000
Message-ID: <352378.c2448271665@nixpkgs.nixlore.dev>
In-Reply-To: <352378@nixpkgs.nixlore.dev>
References: <352378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352378#issuecomment-2448271665
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @NickCao are you planning to open a PR back to upstream regarding this?
> 
> I'm not even sure if this should be considered a coreutils bug.

Or our `install` should be wrapped with `--strip-program`

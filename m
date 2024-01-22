From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix `strip` option mangling on x86_64-darwin
Date: Mon, 22 Jan 2024 10:47:25 +0000
Message-ID: <282849.c1903728215@nixpkgs.nixlore.dev>
In-Reply-To: <282849@nixpkgs.nixlore.dev>
References: <282849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282849#issuecomment-1903728215
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'build.rs')
> 
> So `--replace-fail` I guess?

Good point! Switched to `--replace-fail`.

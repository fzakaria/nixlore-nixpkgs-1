From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs-manual.lib-docs (aarch64-darwin)
Date: Wed, 11 Sep 2024 09:41:10 +0000
Message-ID: <339808.c2343152089@nixpkgs.nixlore.dev>
In-Reply-To: <339808@nixpkgs.nixlore.dev>
References: <339808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339808#issuecomment-2343152089
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still getting this with current master.
> 
> Could anyone from @NixOS/darwin-maintainers confirm whether this is a "me" issue? (You'll only need the `--rebuild` if you've built it before.)

I'm seeing the same error with the sandbox enabled (`auto-optimize-store` is disabled)

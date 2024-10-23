From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Wed, 23 Oct 2024 19:15:01 +0000
Message-ID: <350367.c2433235209@nixpkgs.nixlore.dev>
In-Reply-To: <350367@nixpkgs.nixlore.dev>
References: <350367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350367#issuecomment-2433235209
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anybody have an idea how the `rga-fzf-open.dSYM` ends up in there? And is this even needed or just an artifact that ends up there for no real reason?

If the latter is actually the case, we could also just `rm` it before creating the wrappers.

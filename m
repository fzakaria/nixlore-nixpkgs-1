From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu: add g prefix for compatibility of macos homebrew
Date: Fri, 20 Jun 2025 16:45:34 +0000
Message-ID: <418166.c2992236393@nixpkgs.nixlore.dev>
In-Reply-To: <418166@nixpkgs.nixlore.dev>
References: <418166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418166#issuecomment-2992236393
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question: should I use just symlink or rebuild with `--program-prefix=g`? 
* use symlink will reduce disk usage
* use `--program-prefix=g` will have the bonus that the manpages also get prefixed with 'g'.

From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: Install shell completions for bash, zsh and fish
Date: Thu, 15 Aug 2024 16:56:05 +0000
Message-ID: <334848.c2291715788@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848#issuecomment-2291715788
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbrandl oh dang, that should be changed upstream then. I'm working towards a 0.10.0 release, and will add that in before then.  I'm sorry to ask you to look into fish. No timeline guarantees though, so if you can revert this PR back to bash and zsh, then when I'm done it upstream we can update the shell completion installation in a future PR to include fish.

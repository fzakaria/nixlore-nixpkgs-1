From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: Install shell completions for bash, zsh and fish
Date: Thu, 15 Aug 2024 17:53:32 +0000
Message-ID: <334848.c2291856053@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848#issuecomment-2291856053
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the fish completion again. But there still is the problem with sourcing the completion scripts without the `PROG` environment variable. I could just wrap or patch the scripts to set `PROG=tea`. That might work but I would have to test it first. Or will you change that upstream, too. If so, I will wait for the 0.10.0 release and reopen the nixpkgs PR, once that's done.

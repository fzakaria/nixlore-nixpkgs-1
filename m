From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 1.0.1 -> 1.0.2
Date: Sat, 03 Aug 2024 13:52:02 +0000
Message-ID: <331751.c2266718873@nixpkgs.nixlore.dev>
In-Reply-To: <331751@nixpkgs.nixlore.dev>
References: <331751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331751#issuecomment-2266718873
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chewblacka Please generate completions with --completions-zsh.
> 
> I will remove autocomplete files from repo soon, because they are duplicating. Or should I add them to releases?

Problem with generating completion file at build time is when cross compiling, you can't run the freshly built binary (unless with an emulator like qemu). I see that the completion files are just hardcoded in the source code, can we use some pre processor magic to embed them instead (Until we get C23)?

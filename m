From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Tue, 10 Nov 2026 22:42:04 +0000
Message-ID: <343470.c6781304909@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6781304909
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I am not convinced. For these 3 examples, I still think pros of patching outweigh the cons. The cases you described are not common.

Yeah, I just picked three that were well known but they are a bit too ubiquitous/stable to be good examples.
What about typst then? Its closure is 'only' 100MB but to me it's another program that should be left to an user/project's environment (I've used this one a few times via project-specific `shell.nix` and one could make a case you don't want to mess without the output, but it's another compiler...). Anyway, I'll stop here I wasn't trying to be annoying or win any kind of argument.

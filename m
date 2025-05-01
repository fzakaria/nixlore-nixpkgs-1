From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Thu, 01 May 2025 21:38:56 +0000
Message-ID: <402998.c2845839890@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2845839890
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the bug template system output, is this an issue with mixing nixpkgs revisions?

That's most likely it. Sorry for the confusion!

Folks, please don't mix your channels. Use only a single definition of `pkgs`.

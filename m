From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: drop rust-analyzer-build-deps and update
Date: Tue, 25 Feb 2025 05:22:30 +0000
Message-ID: <384943.c2680572404@nixpkgs.nixlore.dev>
In-Reply-To: <384943@nixpkgs.nixlore.dev>
References: <384943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384943#issuecomment-2680572404
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested 

rust-analyzer-unwrapped
rust-analyzer
vscode-extensions.rust-lang.rust-analyzer
vimPlugins.coc-rust-analyzer
nodePackages_latest.coc-rust-analyzer
nodePackages.coc-rust-analyzer

and they all build fine. looks like this is truly unused

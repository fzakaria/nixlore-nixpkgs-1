From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nixos/maybe-finance
Date: Tue, 22 Jul 2025 17:38:50 +0000
Message-ID: <344591.c3104035745@nixpkgs.nixlore.dev>
In-Reply-To: <344591@nixpkgs.nixlore.dev>
References: <344591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344591#issuecomment-3104035745
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this, but it appears bundix is unmaintained and cannot handle the Gemfile/Gemfile.lock presented by maybe, for reasons I can't parse because the error is very esoteric. It matches this issue https://github.com/nix-community/bundix/issues/57

https://github.com/inscapist/ruby-nix exists, and I am confused why we are not making use of it in Nixpkgs, given the last commit to nix-community/bundix was 2 years ago.

From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-completion-language-server: init at 0-unstable-2025-01-31
Date: Sat, 01 Feb 2025 19:32:48 +0000
Message-ID: <378338.c2629082414@nixpkgs.nixlore.dev>
In-Reply-To: <378338@nixpkgs.nixlore.dev>
References: <378338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378338#issuecomment-2629082414
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. What is you experience with using this feature for other packages? As far as I can tell from this https://github.com/estin/simple-completion-language-server/issues/124#issuecomment-2603794515 the project author intends to use tags and semver for releases in the future, so it is probably best not to include.

I am relatively new to nixpkgs and I don't maintain packages yet, so I don't have experience with this.
Without `extraArgs = [ "--version=branch=main" ];`, it will use the newest tag (with SemVer) instead of the newest commit.
So it's possible to add this later, after upstream starts to use SemVer and Git Tags.

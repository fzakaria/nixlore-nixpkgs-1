From: "plcplc" <plcplc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package zed editor
Date: Sat, 08 Jun 2024 22:30:27 +0000
Message-ID: <318376.c2156210635@nixpkgs.nixlore.dev>
In-Reply-To: <318376@nixpkgs.nixlore.dev>
References: <318376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318376#issuecomment-2156210635
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, it turns out that the zed editor has already been packaged (and more elaborately than my attempt by the looks of it) in the `by-name` directory. (this seems like a 'new' thing - I had expected to find it in 'all-packages.nix', but I'm at least one or more years out of date contributing to nixpkgs)

I only discovered that when the `Check pkgs/by-name / check (pull_request_target)` CI check failed - if I knew I wouldn't have attempted it myself ;-)

I suppose I simply had only checked with nixpkgs from the nixos-unstable channel rather than the git master branch.

As such I'll close this PR, since it's superfluous.

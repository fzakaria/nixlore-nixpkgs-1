From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 20:21:26 +0000
Message-ID: <282377.c1969846387@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969846387
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I even understood the original motivation for this PR, as the PR description explains what the changes are, rather than _why_.

What was the intention behind switching to configPackages?

Also, I find it extremely questionable that a massive change affecting anyone who uses wayland (plus all X users who use pw) was merged without feedback or testing, and new PRs continue to get merged in this fashion.

I will note that there are zero functionality tests for pw or wp at the moment.

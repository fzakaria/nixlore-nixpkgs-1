From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Thu, 10 Jul 2025 18:58:21 +0000
Message-ID: <419940.c3058603782@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3058603782
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Separate the art for the artist" is, I think, not an applicable concept in this situation because part of supporting xlibre in a distro would include interacting with it's developers for things like submitting patches and bug reports, or communicating about security fixes. 

Maintaining the package means that the maintainer takes up the risk of having to interact with upstream, and the policy is that they are allowed to take this risk (and are still bound to do better here than the upstream does there, communication-wise). 

What is asked for, though, is an easy switch-out for xserver package, which definitely leaves interaction or not with upstream to those who package the server out-of-tree, but simplifies the overrides when using mainline NixOS.

> Conveniently, the low quality of the technical aspects of the project's work means that evaluating the social aspects is currently unnecessary.

I am probably as «X11 is actually better stack design than Wayland» as it gets, but after following some links, I agree about the low technical quality of some of the recent Xlibre changes.

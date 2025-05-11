From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 11 May 2025 13:46:49 +0000
Message-ID: <282798.c2869865765@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2869865765
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Asking on every PR "how do I apply this PR" is practically spam, ask on discourse.nixos.org if you want.
> 
> PR comments are for feedback on the content of the PR.

To be fair, that was not what was asked, because just applying the PR didn't work in this case. It was especially about the part
> FWIW: until these PRs land, you can just vendor the functions locally without needing to rebuild the world.
which is something that definitely needs explaining.

I agree that both of these should not be discussed here, but you have to consider that more and more packages are not updated because of the rust issues, so people will naturally stumble upon this PR when looking for a solution.

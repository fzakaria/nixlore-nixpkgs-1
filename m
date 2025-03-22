From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: pkg/buffybox -> 56a9867e90ece88596e330774da64cf277069b59
Date: Sat, 22 Mar 2025 16:15:18 +0000
Message-ID: <392081.c2745338360@nixpkgs.nixlore.dev>
In-Reply-To: <392081@nixpkgs.nixlore.dev>
References: <392081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392081#issuecomment-2745338360
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that you usually use different branches in the same fork.
Like create e.g. an `update-buffybox` branch from your forks master branch then work in there to update buffybox. You can then just create another branch to fix or update or whatever any other package.

I have updated the rev and hash but unfortunately the updated buffybox doesn't build for me with just these changes, so I don't feel confident to open a PR.

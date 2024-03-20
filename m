From: "omar-polo" <omar-polo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 16:18:46 +0000
Message-ID: <297154.c2009972381@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2009972381
X-GitHub-Login: omar-polo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wahjava I haven't realized that going with this approach got needs to be rebuilt every time openssh is, which is a bit annoying.  So, should we go with changing the `execv` with `execvp` and set the path to just `ssh`?  I'll update the PR soon, and will ask the other developers upstream what they think of the change.

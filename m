From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytensor: fix hash
Date: Mon, 21 Apr 2025 10:20:51 +0000
Message-ID: <400483.c2818113964@nixpkgs.nixlore.dev>
In-Reply-To: <400483@nixpkgs.nixlore.dev>
References: <400483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400483#issuecomment-2818113964
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > what am i missing, this PR changes hash for git tag, so unless they force push tag, hash should be same
> 
> No, see my explanation at the top.

@dotlambda 

I am still not seeing it, 

change is to hash passed to  `fetchFromGitHub`. explanation at the top references python script. does that python script has affect on `fetchFromGithub` ?

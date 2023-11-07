From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-fzf-tab fails at startup
Date: Tue, 07 Nov 2023 10:43:14 +0000
Message-ID: <265955.c1798253219@nixpkgs.nixlore.dev>
In-Reply-To: <265955@nixpkgs.nixlore.dev>
References: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955#issuecomment-1798253219
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, thanks for the quick reply. Yes, my nixos follows stable channel and some of my regular packages come from nixpkgs-unstable. 

I switched to use this package from the stable channel as I didn't need it in the most recent version which solved the problem. 

I am only surprised by this error as I would expect regular packages as fzftab to work regardless of which channel they come from. Though this probably stems from my lack of understanding of how zsh+fzftab works and it is not a nixpkgs issue, hence I am going to close this issue.

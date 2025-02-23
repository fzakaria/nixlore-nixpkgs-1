From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sun, 23 Feb 2025 22:37:00 +0000
Message-ID: <384285.c2677155300@nixpkgs.nixlore.dev>
In-Reply-To: <384285@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#issuecomment-2677155300
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There needs to be a better solution than referencing `/build` directly.
> 
> I think you need to motivate why it isn't the most elegant one, instead of mucking about with patching configure scripts.

See my reply above. This is not about elegance, but the fact that it is a fragile solution. 
I am certainly willing to help out to find a solution here, but stating there is no other solution on your end is not very productive.
(e.g. what about using `pwd` to define the path solve the above mentioned issues?)

Note: I also find your tone inappropriate here.

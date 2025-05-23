From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Fri, 23 May 2025 01:52:48 +0000
Message-ID: <409968.c2903033667@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#issuecomment-2903033667
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs 😄 That's quite a lot of commits in this PR; let's start by making reviewing this PR easier for us reviewers. nixpkgs has [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions); we tend to use one commit per atomic change; Start by adding yourself to the maintainer list in your very first commit, then "init" all your packages in the correct order. Each commit should be buildable. In this case the maintainer and formatting commits should be merged into the package init commits.
> 
> Take some time to read the commit conventions, and CONTRIBUTING.md in general 😄 looking forward to reviewing this PR when you're done, looks like quite a lot of work!

Thanks! I rewrote the history so that here is now one commit per new package and verified that each commit is buildable with `nix-build`. It should be easier to review now.

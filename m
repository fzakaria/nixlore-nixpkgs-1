From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sat, 08 Jun 2024 22:32:18 +0000
Message-ID: <315409.c2156211119@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2156211119
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Updated the PR to use more libraries from the system instead of the builtin ones
> 
> thanks for doing that, it really helps us when a new security vulnerability comes to light.
> 
> Some things that come to mind:
> 
>     * if you're still in the process of developing the PR, I think it's good to to mark it as draft
> 
>     * since I started the PR, there's a new convention in nixpkgs on the location of package definition. Could you move `pkgs/applications/audio/ossia-score/default.nix` to `pkgs/by-name/os/ossia-score/package.nix`, and remove the modifications from `pkgs/top-level/all-packages.nix`? This would allow us to use [nixpkgs-merge-bot](https://github.com/NixOS/nixpkgs/blob/b924370a5ec14549285da9c36e4f2cbd2e722f62/CONTRIBUTING.md#how-to-merge-pull-requests)

done :) I don't think I have any others modifications to do. I'm trying to reproduce the build failure of @magnetophon but no luck so far.

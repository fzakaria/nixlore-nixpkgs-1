From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Sun, 07 Jan 2024 19:39:25 +0000
Message-ID: <278498.c1880151656@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1880151656
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fetch updated Nixpkgs master in your local checkout and `git rebase --onto` it. I don't know your setup or workflow, but this is what I would do in my checkout:
> 
> ```shell
> # "upstream" remote is https://github.com/NixOS/nixpkgs
> # git remote add upstream 'https://github.com/NixOS/nixpkgs'
> git switch my-branch
> git fetch upstream master
> git rebase --onto upstream/master -i HEAD~1 # or however many commits i want to rebase onto it
> # check in the rebase editor that everything looks good, then save & exit
> # double-check that everything looks correct and still works before force-pushing!
> git push -f
> ```

Thanks! Can you check now if it works?

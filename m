From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: init at 3.5.1.75119
Date: Wed, 22 May 2024 10:08:23 +0000
Message-ID: <313158.c2124402924@nixpkgs.nixlore.dev>
In-Reply-To: <313158@nixpkgs.nixlore.dev>
References: <313158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313158#issuecomment-2124402924
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pluiedev Thanks. I have a question regarding the best practice for squashing commits: Won´t the commits be squashed automatically anyway when merging? So what is the benefit of squashing them again before the merge?
> 
> I am asking because I quite like having the full history (single commits) in the pull request because it happened more than once that I remembered something I have done for another package, then got confused why I have done thing X, click on my pull request and finally realise thanks to the whole history that thing X was replaced by best practice Y 😃 .

Nixpkgs committers usually don't do squash merges :sweat_smile: That's why you see people amending and force pushing stuff all the time, or squashing them before merging

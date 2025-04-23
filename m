From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 16:53:44 +0000
Message-ID: <400930.c2824939538@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2824939538
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I disagree, we are taking a package that was automatic and adding manual requirements to updating it again.
> 
> What "manual requirement" are you talking about? Currently, there _is_ a manual requirement (irrlicht rev pin inside of the script) which I'm _removing_ to make it more automatic (latest irrlicht whenever new edopro tag is found).
 
OOPS MY BAD LMAO. I pinned that for testing and forgot to remove it. I was confused because I knew I wrote the logic you're describing.

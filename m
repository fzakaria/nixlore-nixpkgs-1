From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: sphinx disable test that is flaky on hydra
Date: Fri, 01 Dec 2023 21:34:50 +0000
Message-ID: <271525.c1836808800@nixpkgs.nixlore.dev>
In-Reply-To: <271525@nixpkgs.nixlore.dev>
References: <271525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271525#issuecomment-1836808800
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! 💯
> 
> I think this is just a straight up flaky test and not a hydra-specific issue, for the record. I've been looking at this too and it fails inconsistently for me across a few different systems when deleting from the store and rebuilding, which makes me suspect a race condition of some sort.

good to know that its a flake, I build it many times locally with different versions of python and never failed

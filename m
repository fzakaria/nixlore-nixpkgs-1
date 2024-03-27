From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.22.0 -> 0.22.2, python311Packages.transformers: 4.39.1 -> 4.39.2
Date: Wed, 27 Mar 2024 17:06:53 +0000
Message-ID: <299198.c2023331060@nixpkgs.nixlore.dev>
In-Reply-To: <299198@nixpkgs.nixlore.dev>
References: <299198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299198#issuecomment-2023331060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > shows one package in the failing list that succeeds on master without this change.
> 
> Looks like it was just "bad luck". I re-ran `nixpkgs-review` and it has built fine this time.

ok. what about the other archs? the change looks simple enough but i can't merge a commit from a package that is showing so many broken packages. can use `hydra-check` from nixpkgs with `--arch` arg to specify other systems to verify they are broken on master. thx.

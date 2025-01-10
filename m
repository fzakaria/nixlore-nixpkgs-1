From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bat: 0.24.0 -> 0.25.0
Date: Fri, 10 Jan 2025 10:45:39 +0000
Message-ID: <371913.c2582401114@nixpkgs.nixlore.dev>
In-Reply-To: <371913@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913#issuecomment-2582401114
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minhtrancccp On the nix side it's running the checks here https://github.com/NixOS/nixpkgs/blob/8cde48031da322bb1039740d72816fde20aea25f/pkgs/tools/misc/bat-extras/default.nix#L74 
and the test.sh comes from https://github.com/eth-p/bat-extras/blob/master/test.sh in that project. 

I don't know much more beyond that. I hadn't even heard of bat-extras before it failed during running `nixpkgs-review` to be honest. But I hope this helps get you on the right track :)

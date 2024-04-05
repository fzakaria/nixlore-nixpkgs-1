From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pybind11: 2.11.1 -> 2.12.0
Date: Fri, 05 Apr 2024 06:32:31 +0000
Message-ID: <299864.c2039045840@nixpkgs.nixlore.dev>
In-Reply-To: <299864@nixpkgs.nixlore.dev>
References: <299864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299864#issuecomment-2039045840
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I saw earlier deeper errors in ofborg from dependencies of pybind. I tested a better but similar version of this change upon the master branch, and it seems to be fine. 

I also don't understand the cython_3 error in ansible-pylibssh that ofborg reports upon.. I sort of fixed it but it won't pick up my change. I think this can be cooked in `staging`, the ofborg error is not fatal of course because it's not the `master` branch. cc @mweinelt .

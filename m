From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: fix path issue
Date: Mon, 25 Nov 2024 22:00:27 +0000
Message-ID: <358950.c2499123867@nixpkgs.nixlore.dev>
In-Reply-To: <358950@nixpkgs.nixlore.dev>
References: <358950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358950#issuecomment-2499123867
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa can you please read this issue through and tell us how to go about this package in the long run?
https://github.com/tesujimath/bash-env-json/issues/14

I want to know if there are any other nixpkgs packages that use nix code from the repo they are downloading to build the package and if it is even possible.

And if it is, is it allowed due to the fact that nix reviewers will have to review outside code that is imported before merging the updated derivation.

I think I already know the answer but I don't think I should be the one to say the final verdict to the maintainer of the program because I am just a package maintainer in nixpkgs who doesn't know all the rules, not an authority.

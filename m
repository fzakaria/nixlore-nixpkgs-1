From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Wed, 02 Apr 2025 09:49:09 +0000
Message-ID: <395109.c2772034274@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#issuecomment-2772034274
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also suggest renaming the package to `cnspr` since that's what we're building now, but this can be done in a follow-up PR.
> 
> Should we rename the package to `cnspr` if the project is still called `cnsprcy` though? We already had it that the output binary was called `cnspr` in `meta.mainProgram`.

That's a fair point to make, but that was before the binary was split off from the main project. Now, there is a [clear distinction](https://crates.io/search?q=cnsprcy) between the project's library and binary and it doesn't fully make sense to build one and get the other.

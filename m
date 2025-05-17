From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: replace `withAda` with `languages`
Date: Sat, 17 May 2025 15:21:40 +0000
Message-ID: <407978.c2888455920@nixpkgs.nixlore.dev>
In-Reply-To: <407978@nixpkgs.nixlore.dev>
References: <407978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407978#issuecomment-2888455920
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > What is the problem that is solved?
> > 
> > 
> > According to @WeirdTreeThing `c++` is needed in some cases to build chrome EC firmware. We also noticed that Ada support causes bigger binaries, which in particular causes issues on google-kukui.
> > This PR introduces flexibility for these and other use cases which may come up.
> 
> This package does not cover the chrome ec firmware.

While it it an example, it is a established use case of the upstream project (crossgcc)

Also this PR merely implements a upstream build argument. If you find any significant downsides of this change please elaborate.

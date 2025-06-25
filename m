From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plantuml: 0.8.0 -> 0.8.0-unstable-2022-12-28; fix build
Date: Wed, 25 Jun 2025 02:32:21 +0000
Message-ID: <418926.c3002492982@nixpkgs.nixlore.dev>
In-Reply-To: <418926@nixpkgs.nixlore.dev>
References: <418926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418926#issuecomment-3002492982
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we ask [upstream](https://github.com/sytsereitsma/mdbook-plantuml) to produce a new release?
> 
> If so, do we know what change(s) in NixPkgs made the latest released version 0.8.0 not build anymore? (It'd be probably good to mention this in an upstream issue requesting a new release.)

I don’t think it’s worth asking upstream for a new release at this point — the repository hasn’t seen any activity in quite a while, so the chances of getting a response seem low.

As for the build failure in v0.8.0, it appears to be related to Rust version compatibility. The latest upstream commit already resolves the issue, and since it doesn’t introduce anything risky or controversial, I’d suggest we just bump to that commit and move on. That seems like a more practical solution.

If upstream does become active again, we can always follow up with a request for a tagged release later.

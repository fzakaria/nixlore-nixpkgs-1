From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Wed, 13 Dec 2023 14:08:24 +0000
Message-ID: <273220.c1853986003@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1853986003
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my honest impression reading the conversation on this PR is that we are now going round and round with the same arguments being repeated again and again, and we have seen all the different positions on the matter. I don't think we are actually going to have different feedback discussing this on other platforms or opening an RFC for this. 
The matter at hand here is merely: *Given our **current** contribution model, should maintainers be reachable on github via automation and as such have their github handle in the `maintainer-list.nix` file?* 
On this question, it looks to me that there is no controversy between all the core nixpkgs contributors that have participated in that conversation and as such I think **we should merge this PR**.

The other matter that have been discussed a lot and that is **not** in the scope of this PR is: *How can we improve our tooling and contribution model to allow for the most inclusive contribution process and not force people to rely on github while not inflicting further energy drain to our contributors?* This question should indeed continue to be discussed out of this PR for example on discourse or matrix so that we can adopt long terms goals in that area.

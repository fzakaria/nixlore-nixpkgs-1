From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:20:38 +0000
Message-ID: <397604.c2795738817@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795738817
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also worried that it could break a bunch of things. I fully agree. I need to get as many people building stuff and checking as possible because when I replace my nixpkgs, everything builds successfully that has had to build so far, except, it takes 3 hours to build most things when I replace nixpkgs itself, rather than targetedly replace it for derivations. Because there are just that many packages that use this.

I am going to mark it as a draft and figure out how to add tests to it maybe for existing behavior? I will use your grep and grab some real ones maybe? Im going to let the CI finish its last 2 checks out of curiosity and then put it back as draft.

But ideally, this will be drop in for the old one, and I am confident enough in saying that that I THINK we can get away with changing it and doing the `makeWrapper interface` we have created justice

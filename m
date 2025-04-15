From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbor-diag: 0.8.8 -> 0.9.6
Date: Tue, 15 Apr 2025 13:46:58 +0000
Message-ID: <368903.c2805118280@nixpkgs.nixlore.dev>
In-Reply-To: <368903@nixpkgs.nixlore.dev>
References: <368903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368903#issuecomment-2805118280
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `compactor` fails to build on master eitherway.
> 
> hmmm, I also get the `compactor` build failure with this PR, but `compactor` builds for me on nixpkgs master.

My comment was on Feb 9 2025, since then 83fdee8d66e0 has landed which I pressume fixed the build on master. Rebasing this branch on top of master confirms that compactor doesn't build with cbor-diag 0.9.5, I think we'll need to pin cbor-diag to 0.8.8 on compactor to fix the build failure.

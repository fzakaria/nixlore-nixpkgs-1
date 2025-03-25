From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Use --hash-unit-ids when supported
Date: Tue, 25 Mar 2025 09:40:19 +0000
Message-ID: <391889.c2750661942@nixpkgs.nixlore.dev>
In-Reply-To: <391889@nixpkgs.nixlore.dev>
References: <391889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391889#issuecomment-2750661942
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann It is going to become the default, you should also enable it when distributing. I think it has been opt-in until now just-in-case there were any unforeseen issues with the change to using hashes. 

See MR: https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13444

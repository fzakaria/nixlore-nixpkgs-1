From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Mon, 01 Jul 2024 10:07:32 +0000
Message-ID: <273815.c2199746904@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-2199746904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purepani No worries! Thanks for highlighting POP. It seems to be a good object system, but the added complexity seems to be a problem, both in terms of contributors having to learn yet another composition mechanism (even if it may be worth learning), and for the possible performance issue raised [here](https://github.com/NixOS/rfcs/pull/91/files#diff-31f36493ab62ba58abd2b11765ebec661b3413e60f0c4872055fe1d3f9243458R362), especially as I do expect it to be amplified by [this](https://github.com/NixOS/rfcs/pull/91/files#diff-31f36493ab62ba58abd2b11765ebec661b3413e60f0c4872055fe1d3f9243458R379).

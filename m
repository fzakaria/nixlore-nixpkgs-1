From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Sun, 09 Jun 2024 23:17:56 +0000
Message-ID: <317840.c2156871154@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2156871154
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 The original haskell package is actually marked broken and thus the module is not really usable. I could have the module package default pointed back the haskell one if that's okay, or I could include the module changes as well.

The reason I don't want to include that in this PR is 1) avoid bigger PR and testing headache 2) I am currently not familiar w/ testing nixos modules yet thus this will stale for a while until I put all pieces together. 

I will start lookin at the module tho, since i would like to use that module as well.

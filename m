From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: 0.14.3 -> 0.14.4
Date: Tue, 01 Jul 2025 11:22:03 +0000
Message-ID: <418376.c3023506725@nixpkgs.nixlore.dev>
In-Reply-To: <418376@nixpkgs.nixlore.dev>
References: <418376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418376#issuecomment-3023506725
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @malikwirin
> 
> I tried to ping you in the chat. 14.4 is outdated - pre-hardfork coin cores - and 14.5 wasnt tagged. please update to 14.6
> 
> coincurve is now under basicswap org, and is included in the requirements.txt. not sure is nixpkgs uses the requirements.txt though

Sorry I am not as active on discord because I dont like it. Dealing with pyproject.toml is easier on Nix. Maybe the official maintainer of the Nix Package @linsui can help with the changed requirements. I also want to look into enabling a test-phase in the nix package definition so we can bump versions with more confidence in the future.

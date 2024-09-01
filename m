From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] (deprecated) stardrop: init at 1.2.1
Date: Sun, 01 Sep 2024 14:33:40 +0000
Message-ID: <338661.c2323367794@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661#issuecomment-2323367794
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not yet pushed the changes but I have added an FHS environment to the package. This was recommended on the Matrix channel since it launches a game.

I saw the FHS you posted on Matrix. My only nit with it is that you should avoid using the `pname` variable everywhere, and hardcode executable names instead. Overriding the `pname` shouldn't alter the final derivation.

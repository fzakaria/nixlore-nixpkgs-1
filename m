From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim ruby_provider: 0.9.0 -> 0.10.0
Date: Mon, 12 Aug 2024 17:42:12 +0000
Message-ID: <332256.c2284582311@nixpkgs.nixlore.dev>
In-Reply-To: <332256@nixpkgs.nixlore.dev>
References: <332256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332256#issuecomment-2284582311
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, bundle didnt do that, and neovim checkhealth only mentions 0.10.0 and 0.9.0, and bundix needs to be able to find the version too. You would have to do that manually, and idk enough about ruby to say if thats a problem or not. You can see the command in my original comment that I ran to do the upgrade.

So, I dont really know if it should be 0.10.1 or not. Going with the most recent major version sounded like a safe bet to me, and its the one nightly tells me about.

All I did was run https://github.com/BirdeeHub/neovim_ruby_updater on it

From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Wed, 25 Oct 2023 20:52:17 +0000
Message-ID: <261103.c1780036563@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1780036563
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've been daily-driving this for like 10 days now. The only issue I have run into is that `global.lua` runs before the lunarvim stuff is available on first run. I'm not sure if this is by design, or if global.lua is running at the wrong part of startup (sorry, I'm new to lunarvim). By putting a bunch of my init code inside of an "if" block, it allows everything to work after first-run.
https://github.com/buckley310/nixos-config/blob/1f51f65c390d8b9c67c1664bced3c4e81fb3d1d2/modules/vim/init.lua

So yeah, if that quirk is by design, I would say everything works well for me. If not, that was my only issue.

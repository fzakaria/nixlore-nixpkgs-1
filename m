From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: use config file instead of passing flags
Date: Thu, 05 Feb 2026 16:03:39 +0000
Message-ID: <314621.c3854594407@nixpkgs.nixlore.dev>
In-Reply-To: <314621@nixpkgs.nixlore.dev>
References: <314621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314621#issuecomment-3854594407
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR will need a rebase after #487125, but this PR should include that new option either way.

I've tried using this for a bit and it seems to be working fine (though I haven't tested it thoroughly). It probably should fill out more of the config options (such as the journeypermission ones, which can probably be split into groups like `services.terraria.journeypermissions.time.setfrozen`). I also wonder if the use of options like `worldpath` would make it possible (or at least easier) to have something where if `services.terraria.worldPath` is a relative path, it's considered relative to `service.terraria.dataDir` (though at this point I'm just spitballing ideas).

I like the PR, but I don't know Terraria well enough to really validate it beyond limited testing.

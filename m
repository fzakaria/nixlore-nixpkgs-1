From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: Support running TShock instead
Date: Sat, 10 May 2025 09:51:58 +0000
Message-ID: <405322.r2830694512@nixpkgs.nixlore.dev>
In-Reply-To: <405322@nixpkgs.nixlore.dev>
References: <405322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405322#pullrequestreview-2830694512
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question would be:
How compatible is TShock with the vanilla server's command line flags?
It seemed to work with `-world` and `-port`, but maybe TShock handles `-banlist` differently (just a guess)

---

Also, I have [an old PR](https://github.com/NixOS/nixpkgs/pull/314621) which I haven't finished yet, which makes it so that instead of command line flags, a config file is used to configure the server.
However, I'm aware that tshock has `tshock/config.json`, but I don't know how that would conflict with a vanilla config file.

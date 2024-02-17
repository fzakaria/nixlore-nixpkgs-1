From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 17 Feb 2024 23:32:04 +0000
Message-ID: <287923.c1950546831@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-1950546831
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are allowed, I'd like to be a contributor, thank you!

If you have any other PR in the works that be the ideal place to add yourself, given this PR is very likely a good ways away from being merged.

> Do you mean during tests?

no I mean in selecting the options for the service, the idea is to prevent the user from using options which require declarative config is used. since we don't want to force everyone to use declared config but we always want to make options which depend on it such as `openFirewall` and the use of strict protect system in the service.
should be an easy problem to solve, just been distracted.

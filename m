From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 16 May 2024 17:27:38 +0000
Message-ID: <287923.r2061298653@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#pullrequestreview-2061298653
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly minor changes. Hopefully someone can figure out how to correctly type the serverConfig option.

> in my previous attempt at this https://github.com/NixOS/nixpkgs/pull/278239 i was advised to simply make use of the service from the package, I'm unsure how to do this.

You can do this with `systemd.packages`, though I think the current serviceconfig is fine.

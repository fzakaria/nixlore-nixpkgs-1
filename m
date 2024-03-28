From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 04:31:42 +0000
Message-ID: <296679.c2024375398@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2024375398
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome. I'll give it a spin tomorrow. For my use case the full stack mode is fine. It's really nice OCIS has that feature.

One problem with the fullstack mode is it starts 33 (!) services right now, that block 33 ports, and the user does not get any control over them. That needs to be addressed.

I need to up my Nix-game. There are [so many services](https://doc.owncloud.com/ocis/next/deployment/services/services.html), and I'm sure new ones will get added over time, that manually adding config options for them all is going to be painful, not to mention maintenance and debugging.

I'd like to just make a list and generate all the systemd service configs for each of them, but again, my Nix-fu is pretty weak ATM. If you know any other module that does something (autogenerate systemd service config from some list), I'll be happy to work on it over coming weeks.

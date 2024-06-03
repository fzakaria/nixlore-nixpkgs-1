From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Mon, 03 Jun 2024 09:11:34 +0000
Message-ID: <297434.c2144687627@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2144687627
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry for not answering. Yes, you're right, adding `services.xserver.enable = true;` fixed the error I reported.

There's still the same issue with `ly` starting the systemd graphical-session.target too soon. But I don't think that's an issue with this PR, so I vote to merge this.

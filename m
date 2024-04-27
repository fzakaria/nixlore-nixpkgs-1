From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-irc: fix chown of registration.yml in pre-script
Date: Sat, 27 Apr 2024 19:11:38 +0000
Message-ID: <307264.c2081155161@nixpkgs.nixlore.dev>
In-Reply-To: <307264@nixpkgs.nixlore.dev>
References: <307264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307264#issuecomment-2081155161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that at some point the permissions were just correct and no chmod was required.

From: "shombando" <shombando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2024.08 -> 2024.11
Date: Sat, 14 Sep 2024 22:56:17 +0000
Message-ID: <341510.c2351205129@nixpkgs.nixlore.dev>
In-Reply-To: <341510@nixpkgs.nixlore.dev>
References: <341510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341510#issuecomment-2351205129
X-GitHub-Login: shombando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex that's odd, both the existing nixpkgs and this version work for me (in nix-shell and as installed). I wonder if the application is looking for a config file that doesn't exist, I installed mine via home-manager so both versions have that available at startup.
I'm happy to do some testing if you have any ideas.

From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 07 Aug 2024 13:08:14 +0000
Message-ID: <317544.c2273434321@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2273434321
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mksafavi 

If I put your lines in my config. it won't start the daemon and LACT will start in "embedded mode" (aka doesn't do anything).
I do install LACT with `environment.systemPackages`, but to get the daemon to start I have to use the wiki config bit.

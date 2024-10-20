From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wivrn: 0.19 -> 0.20
Date: Sun, 20 Oct 2024 04:51:40 +0000
Message-ID: <349910.c2424593166@nixpkgs.nixlore.dev>
In-Reply-To: <349910@nixpkgs.nixlore.dev>
References: <349910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349910#issuecomment-2424593166
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some testing and maybe avahi-daemon.service is not being properly started?

EDIT: Seems to be an issue w/o this PR, so disregard.

Edit 2: was doubly wrong, I was testing it w/o the systemd service. Everything works as intended.

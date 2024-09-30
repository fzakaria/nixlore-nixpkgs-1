From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius: fix group assignment for radius user
Date: Mon, 30 Sep 2024 13:56:35 +0000
Message-ID: <345514.c2383271275@nixpkgs.nixlore.dev>
In-Reply-To: <345514@nixpkgs.nixlore.dev>
References: <345514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345514#issuecomment-2383271275
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this is my negligence. I had `group = "radius";` in my config but I think a mistake was made when transferring to my nixpkgs PR.

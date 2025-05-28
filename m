From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Wed, 28 May 2025 17:27:47 +0000
Message-ID: <411803.c2917091296@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#issuecomment-2917091296
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we want this. I can see the appeal at face value, but the problem with the version number is actually an upstream bug. It should be fixed there and furthermore if it is fixed there then the nix package breaks until we remove the workaround (so we don't get an update script PR automatically).

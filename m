From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raycast: fix path in update script and bump to 1.84.10
Date: Mon, 04 Nov 2024 08:51:16 +0000
Message-ID: <353470.c2454126181@nixpkgs.nixlore.dev>
In-Reply-To: <353470@nixpkgs.nixlore.dev>
References: <353470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353470#issuecomment-2454126181
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, if anyone can recommend a way of testing pkg builds without needing to add a default file

If you are talking about building in nixpkgs, inside in a nixpkgs checkout, just use `nix-build --attr raycast` from the root repo directory.

If using flakes, `nix build .#raycast` works.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-fortisslvpn: fix cross builds
Date: Sun, 15 Dec 2024 10:30:20 +0000
Message-ID: <365329.c2543778713@nixpkgs.nixlore.dev>
In-Reply-To: <365329@nixpkgs.nixlore.dev>
References: <365329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365329#issuecomment-2543778713
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would additionally set `strictDeps = true`, to decrease the chances it will accidentally break later.

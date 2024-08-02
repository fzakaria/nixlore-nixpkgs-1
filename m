From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 18:59:24 +0000
Message-ID: <331465.c2265968805@nixpkgs.nixlore.dev>
In-Reply-To: <331465@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#issuecomment-2265968805
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good points. I'm halfway through putting up a PR to main. I did go the route of managing the current directory structure with `systemd.tmpfiles`, but `/var/cache` et al, managed directly by the service file is probably an even better idea.

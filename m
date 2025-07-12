From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: allow Frigate service nginx backend to listen on a different IP/port
Date: Sat, 12 Jul 2025 21:44:18 +0000
Message-ID: <424681.c3066071953@nixpkgs.nixlore.dev>
In-Reply-To: <424681@nixpkgs.nixlore.dev>
References: <424681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424681#issuecomment-3066071953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx doesn't listen on these, but points to these and integrates them into a unified virtual http host.

Please just bind nginx to any other port you fancy and use caddy to reverse proxy that nginx vhost.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add webserver option with caddy
Date: Thu, 07 Aug 2025 14:59:07 +0000
Message-ID: <384565.c3164558282@nixpkgs.nixlore.dev>
In-Reply-To: <384565@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565#issuecomment-3164558282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the end of the day it's the maintainer's job to keep the module correct.

And this module is complex for various reasons already. Adding more variants will make this worse. Optional features should really be added into downstream repos at this point. I'm pretty sure that it's still possible to turn off the nginx parts entirely in this module.

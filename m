From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Tue, 03 Dec 2024 18:42:03 +0000
Message-ID: <361191.c2515323241@nixpkgs.nixlore.dev>
In-Reply-To: <361191@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#issuecomment-2515323241
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change reduces setup friction for most users that simply expect a working default avahi configuration when setting `services.avahi.enable = true`.

For most modules, NixOS users only need to activate the corresponding `enable` option and can expect a reasonable and working default configuration. This is currently not the case with the avahi module. The avahi module in it's current state deviates significantly from avahi's defaults. I'm convinced that this doesn't align with user's expectations set by the behaviour of other distributions.

@SuperSandro2000 Please keep in mind, this PR does not suggest enabling avahi by default. Users that want to use avahi and have concerns can still review the default configuration - as they would do on any other distribution.

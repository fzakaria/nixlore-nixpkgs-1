From: "Carl-Llewellyn" <Carl-Llewellyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus opens twice when opened from Firefox
Date: Tue, 17 Jun 2025 23:17:10 +0000
Message-ID: <409003.c2982085207@nixpkgs.nixlore.dev>
In-Reply-To: <409003@nixpkgs.nixlore.dev>
References: <409003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409003#issuecomment-2982085207
X-GitHub-Login: Carl-Llewellyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be an XDG issue? How have you configured opening directories to be handled in your configuration?

I've looked into this myself and it seems to be some way that Firefox is specifically calling it in some odd way. No matter the XDG config it always opens the same way.

Granted, I am on CachyOS which as an Arch distro, not Nix. However, the symptoms are the same.

My current thoughts are that Firefox is loading Nautilus in some way that is causing it to slow down. Then this timeout is causing a second process to be spawned and therefore two instances.

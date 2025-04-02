From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Wed, 02 Apr 2025 10:37:23 +0000
Message-ID: <359533.c2772152564@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2772152564
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe 

> If I do it via Home Manager's [systemd.user.tmpfiles.rules](https://nix-community.github.io/home-manager/options.xhtml#opt-systemd.user.tmpfiles.rules) instead, I still get the same error.

You can't do this using home-manager as your user most likely doesn't have the privileges to write to `/usr`. You **need** to set this up in your NixOS config instead.

The stack smashing error is possibly something unrelated?

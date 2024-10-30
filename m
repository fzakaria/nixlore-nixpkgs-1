From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Wed, 30 Oct 2024 12:28:33 +0000
Message-ID: <352193.c2446974098@nixpkgs.nixlore.dev>
In-Reply-To: <352193@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#issuecomment-2446974098
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re-introducing `wlr` as `default` will break Firefox idle inhibit again.

I wonder why though, doesn't `gtk` come before `wlr`, it should have precedency, unless I am missing something. 


> Does removing `wlr` from `default` break anything for anyone?

@midirhee12

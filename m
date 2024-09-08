From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 01:03:28 +0000
Message-ID: <334557.c2336501262@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2336501262
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't so sure which type to choose when I wrote this module, as I wouldn't consider renovate to be a long running service (as in, doesn't exit), more like a one time script which happens to take a bit longer, thats why I went with oneshot.

Restic also uses oneshot, which is a module i looked at before.

I also noticed that systemctl blocks, but if it's just that, `--no-block` solves that.

I think it would be good to get a few opinions on this.

and sorry, i didn't see your PR until you requested a review. feel free to ping me next time :)

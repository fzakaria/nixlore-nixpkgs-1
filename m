From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: use _experimental-update-script-combinators
Date: Sun, 11 Aug 2024 02:50:51 +0000
Message-ID: <333278.c2282362879@nixpkgs.nixlore.dev>
In-Reply-To: <333278@nixpkgs.nixlore.dev>
References: <333278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333278#issuecomment-2282362879
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the documentation, it should be possible for this to produce two separate commits, one for each attrpath. I would love to test it, since i'm not that familiar with the update combinator myself, but there is no new version yet so... LGTM, lets try!


> What warrants the usage of { command = ["rm" "update-git-commits.txt"]; } on the [example given](https://github.com/NixOS/nixpkgs/blob/f36699f1551ef934fe89e605d7483b075a220002/pkgs/applications/networking/remote/xrdp/default.nix#L157-L161)? Should it be used here?

It's defined here

https://github.com/NixOS/nixpkgs/blob/dff51e13778e9fb5385e757f7a34f11aa5a976d8/pkgs/common-updater/generic-updater.nix#L25

And it just looks like some logs.

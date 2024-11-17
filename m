From: "PhilT" <PhilT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: 1.4.0 -> 1.4.2
Date: Sun, 17 Nov 2024 13:26:14 +0000
Message-ID: <356693.c2481266442@nixpkgs.nixlore.dev>
In-Reply-To: <356693@nixpkgs.nixlore.dev>
References: <356693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356693#issuecomment-2481266442
X-GitHub-Login: PhilT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of https://github.com/NixOS/nixpkgs/pull/328672 and will hang when running ofborg due to the tests requiring xsel or xclip. This is fixed in the other PR. I've rebased my branch so it's up-to-date now and [asked if we can get a new release](https://github.com/firecat53/keepmenu/issues/167) of Keepmenu with the latest changes then hopefully we can get that PR merged.
I don't have permissions to close this but I don't think we need both.

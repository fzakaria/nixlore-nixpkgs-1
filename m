From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: add router_basicauth plugin
Date: Mon, 23 Dec 2024 22:13:39 +0000
Message-ID: <332335.c2560370306@nixpkgs.nixlore.dev>
In-Reply-To: <332335@nixpkgs.nixlore.dev>
References: <332335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332335#issuecomment-2560370306
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if it has `--plugin router_basicauth` it'll fail, since that is built-in

That's it! Everything works if I just don't specify it explicitly. Thanks!

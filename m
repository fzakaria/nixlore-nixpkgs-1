From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: add router_basicauth plugin
Date: Mon, 23 Dec 2024 22:09:15 +0000
Message-ID: <332335.c2560367042@nixpkgs.nixlore.dev>
In-Reply-To: <332335@nixpkgs.nixlore.dev>
References: <332335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332335#issuecomment-2560367042
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what `gitlab:hxtmdev/dav` is, but if it has `--plugin router_basicauth` it'll fail, since that is built-in, not an additional plugin.

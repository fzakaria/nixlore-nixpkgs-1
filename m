From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: add router_basicauth plugin
Date: Mon, 23 Dec 2024 20:41:13 +0000
Message-ID: <332335.c2560273486@nixpkgs.nixlore.dev>
In-Reply-To: <332335@nixpkgs.nixlore.dev>
References: <332335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332335#issuecomment-2560273486
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is already included in uwsgi by default
```bash
$ uwsgi --routers-list
…
redirect-301
basicauth
basicauth-next
rewrite
…
```

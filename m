From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rambox is crashing on start
Date: Mon, 23 Oct 2023 09:19:12 +0000
Message-ID: <261988.c1774769580@nixpkgs.nixlore.dev>
In-Reply-To: <261988@nixpkgs.nixlore.dev>
References: <261988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261988#issuecomment-1774769580
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I just found a workaround. I added this line to the `wrapType2` call:

```
extraPkgs = pkgs: with pkgs; [ procps ];
```

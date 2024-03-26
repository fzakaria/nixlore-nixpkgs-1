From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.10.5 -> 11.11.2
Date: Tue, 26 Mar 2024 17:39:39 +0000
Message-ID: <299183.c2021079308@nixpkgs.nixlore.dev>
In-Reply-To: <299183@nixpkgs.nixlore.dev>
References: <299183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299183#issuecomment-2021079308
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about https://blog.ablaze.one/4125/2024-03-11/?

This [change](https://github.com/Floorp-Projects/Floorp/commit/39f7da3ec844c21f52a7cf1516425d3cfe4f1748) makes floorp unfree software and requires an update to `meta.license`.

```nix
  meta.license = with licenses; [
    mpl20
    cc-by-nc-sa-40
  ];
```

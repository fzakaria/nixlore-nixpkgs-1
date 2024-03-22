From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorriso fails to build from source
Date: Fri, 22 Mar 2024 04:14:09 +0000
Message-ID: <297342.c2014321917@nixpkgs.nixlore.dev>
In-Reply-To: <297342@nixpkgs.nixlore.dev>
References: <297342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297342#issuecomment-2014321917
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How exactly it happened? Here is the url:

```nix
    url = "https://web.archive.org/web/20231206123448/https://www.gnu.org/software/xorriso/xorriso-1.5.7.tar.gz";
```

Is web archive failing??

P.S.: since Xorriso is just another name for libisoburn, I will remove xorriso and link-alias it to libisoburn.

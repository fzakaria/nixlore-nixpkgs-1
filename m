From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] is-it-slop: init at 0-unstable-2026-11-21
Date: Fri, 11 Dec 2026 14:32:46 +0000
Message-ID: <600744.r6300445811@nixpkgs.nixlore.dev>
In-Reply-To: <600744@nixpkgs.nixlore.dev>
References: <600744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600744#pullrequestreview-6300445811
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine but on many repos I'm getting this error

not sure if this is an issue upstream or with this specific package

```
checking 'https://github.com/NixOS/nixpkgs'
it is 14y 6mo 7d 11h old
Error: 
   0: TOML parse error at line 1, column 6
        |
      1 | 404: Not Found
        |      ^
      key with no value, expected `=`
```

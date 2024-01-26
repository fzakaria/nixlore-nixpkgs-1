From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ratbagd: add package option
Date: Fri, 26 Jan 2024 21:56:28 +0000
Message-ID: <284115.r1846608301@nixpkgs.nixlore.dev>
In-Reply-To: <284115@nixpkgs.nixlore.dev>
References: <284115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284115#pullrequestreview-1846608301
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
- package = mkPackageOption pkgs "libratbag";
+ package = mkPackageOption pkgs "libratbag" { };
```

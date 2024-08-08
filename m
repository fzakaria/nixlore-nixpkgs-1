From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 08 Aug 2024 09:34:06 +0000
Message-ID: <274052.rc1709068210@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1708463818@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1708463818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1709068210
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix

```
share/draupnir/node_modules/better-sqlite3/
share/draupnir/node_modules/better-sqlite3/src/better_sqlite3.cpp
share/draupnir/node_modules/better-sqlite3/src/better_sqlite3.hpp
```

Looks like it is here, but does not get build. Ideally we can build it outside of draupnir, as a dedicated package, and patch it in.

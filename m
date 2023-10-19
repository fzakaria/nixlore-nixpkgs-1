From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop-beta .desktop entry broken
Date: Thu, 19 Oct 2023 12:17:31 +0000
Message-ID: <261854.c1770841011@nixpkgs.nixlore.dev>
In-Reply-To: <261854@nixpkgs.nixlore.dev>
References: <261854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261854#issuecomment-1770841011
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since some nixpkgs updates, it is working again. The `--use-tray-icon-beta` switch disappeared and the quotes are now correct:

```
Exec="/nix/store/47c3qvf4jgbznba91cs5y806vgwbhr87-signal-desktop-beta-6.33.0-beta.1/bin/signal-desktop-beta" --no-sandbox %U
```

Pinned nixpkgs version: https://github.com/NixOS/nixpkgs/archive/b5f8ec6be261dfc44c3b56b220e2793d1b61512b.tar.gz

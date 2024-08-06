From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Tue, 06 Aug 2024 10:17:59 +0000
Message-ID: <332229.r2220888280@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#pullrequestreview-2220888280
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing the update script on my system. It was able to successfully update the linux version, but darwin got stuck due to missing `xmllint`.

```log
Running update for:
 - google-chrome-124.0.6533.88: UPDATING ...
 - google-chrome-124.0.6533.88: ERROR

--- SHOWING ERROR LOG FOR google-chrome-124.0.6533.88 ----------------------

warning: The old format conversion sub commands of `nix hash` were deprecated in favor of `nix hash convert`.
/home/masum/Dev-Environment/nixpkgs/pkgs/by-name/go/google-chrome/update.sh: line 68: xmllint: command not found
```

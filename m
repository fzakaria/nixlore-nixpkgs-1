From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: on darwin, move app bundle into Applications folder and add wrapper at bin/ut1999 so `nix run` can start the app
Date: Mon, 10 Feb 2025 15:53:36 +0000
Message-ID: <380727.r2606329183@nixpkgs.nixlore.dev>
In-Reply-To: <380727@nixpkgs.nixlore.dev>
References: <380727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380727#pullrequestreview-2606329183
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
ut> no configure script, doing nothing
ut> Running phase: buildPhase
ut> no Makefile or custom buildPhase, doing nothing
ut> Running phase: installPhase
ut> cp: cannot stat './*': No such file or directory
```

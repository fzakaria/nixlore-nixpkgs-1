From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: avoid pulling in fcitx5
Date: Fri, 25 Apr 2025 03:30:15 +0000
Message-ID: <401534.c2829294958@nixpkgs.nixlore.dev>
In-Reply-To: <401534@nixpkgs.nixlore.dev>
References: <401534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401534#issuecomment-2829294958
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further, fcitx5 pulls in a lot of Qt5 dependencies.

that's mostly a packaging bug. there's actually a PR to fix fcitx5 cross compilation out for review [here](https://github.com/NixOS/nixpkgs/pull/399981).

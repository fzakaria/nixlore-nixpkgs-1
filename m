From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: fix svg support
Date: Tue, 09 Apr 2024 22:58:44 +0000
Message-ID: <302786.c2046170893@nixpkgs.nixlore.dev>
In-Reply-To: <302786@nixpkgs.nixlore.dev>
References: <302786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302786#issuecomment-2046170893
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reword the commit as:

```
graphicsmagick: include pkg-config among nativeBuildInputs

This is necessary in order to enable SVG support.
```

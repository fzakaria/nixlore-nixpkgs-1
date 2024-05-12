From: "TakWolf" <TakWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ark-pixel-font: fix build
Date: Sun, 12 May 2024 15:16:25 +0000
Message-ID: <310779.c2106287288@nixpkgs.nixlore.dev>
In-Reply-To: <310779@nixpkgs.nixlore.dev>
References: <310779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310779#issuecomment-2106287288
X-GitHub-Login: TakWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of `bdffont` and `pcffont` should be able to rollback to Python 10.
I don't know much about Nix, but it seems that they are currently marked as python11



`ark-pixel-font` just released a stable version.

From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xpra: fix service failing to start
Date: Sun, 23 Mar 2025 08:43:26 +0000
Message-ID: <279974.c2746094117@nixpkgs.nixlore.dev>
In-Reply-To: <279974@nixpkgs.nixlore.dev>
References: <279974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279974#issuecomment-2746094117
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--auth` should also be replaced with [pre-socket auth](https://github.com/Xpra-org/xpra/blob/master/docs/Usage/Authentication.md)

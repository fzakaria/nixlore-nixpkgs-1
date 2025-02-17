From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: include schema dir in $out/
Date: Mon, 17 Feb 2025 08:53:52 +0000
Message-ID: <380065.r2620396793@nixpkgs.nixlore.dev>
In-Reply-To: <380065@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065#pullrequestreview-2620396793
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone mind if I put schema/ directly below $out/ instead? Just discovered that Icinga Web's DB migration hook expects schema/ directly in /nix/store/*-icingaweb2-*/

If creating a split package is too much of a hassle, go for it.

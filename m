From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-drive: 0.4.0 -> 0.5.0
Date: Mon, 09 Sep 2024 12:20:10 +0000
Message-ID: <338417.c2337975031@nixpkgs.nixlore.dev>
In-Reply-To: <338417@nixpkgs.nixlore.dev>
References: <338417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338417#issuecomment-2337975031
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait, build is failing on aarch64-linux, seemingly related to the new qp/xdp feature?

Hm, very unfortunate :/ I've opened an upstream issue here https://github.com/fortran-lang/test-drive/issues/44
I don't think this is in any way related to Nix stuff.

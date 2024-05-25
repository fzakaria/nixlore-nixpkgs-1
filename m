From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pykdl: Fix cross
Date: Sat, 25 May 2024 12:14:10 +0000
Message-ID: <314570.c2131235589@nixpkgs.nixlore.dev>
In-Reply-To: <314570@nixpkgs.nixlore.dev>
References: <314570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314570#issuecomment-2131235589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to propagate Python?

Idk if we need to but `buildPythonPackage` propagates python

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 03:47:10 +0000
Message-ID: <264084.c1784431317@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784431317
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you run the tests now that the file is an attrset?

`nix-build -A freetube.passthru.tests` or `nix-build -A nixosTests.freetube`

`passthru.tests` was always attribute set ( even with 1 test )

`nix-build` can build attribute sets, it will just build all derivations, so you will get multiple `result` symlinks

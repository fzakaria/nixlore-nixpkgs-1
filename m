From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.doc8: fix build by pinning docutils to 0.20.x
Date: Thu, 11 Jul 2024 12:19:21 +0000
Message-ID: <326279.c2222787466@nixpkgs.nixlore.dev>
In-Reply-To: <326279@nixpkgs.nixlore.dev>
References: <326279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326279#issuecomment-2222787466
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What could be the correct way to make doc8 build ? Should I do an overlay in doc8 until the upstream is updated ? Import the package from a specific revision of nixpkgs ?

You can adopt it for your project but not for nixpkgs.

Try `pythonRelaxDeps` or submit a patch upstream or mark it as broken.

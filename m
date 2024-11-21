From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: disable hanging tests on aarch64-darwin
Date: Thu, 21 Nov 2024 01:38:58 +0000
Message-ID: <356715.c2489888391@nixpkgs.nixlore.dev>
In-Reply-To: <356715@nixpkgs.nixlore.dev>
References: <356715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356715#issuecomment-2489888391
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syntax looks good to me, but I'm not quit sure if we should disable all tests.

Tests on x86_64-darwin also failed https://hydra.nixos.org/build/278443569/nixlog/2/tail

Maybe we should only disable the following tests on both aarch64-darwin and x86_64-darwin, if that is possible?

```
unit-SerializationXML
unit-Statistics
unit-LinearTimeMMD
unit-PRange
```

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libwebp: build with cmake
Date: Sun, 25 Aug 2024 10:57:28 +0000
Message-ID: <335702.c2308780290@nixpkgs.nixlore.dev>
In-Reply-To: <335702@nixpkgs.nixlore.dev>
References: <335702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335702#issuecomment-2308780290
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work!

```command
$ nix build github:smancill/nixpkgs/libwebp-build-with-cmake#ladybird.tests.nixosTest
```

![screen](https://github.com/user-attachments/assets/61a0e16d-6384-4eaa-b762-59a61cb78401)

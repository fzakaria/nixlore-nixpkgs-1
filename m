From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 05.01.01 -> 05.02.01
Date: Wed, 08 Jan 2025 08:56:14 +0000
Message-ID: <368389.c2577126377@nixpkgs.nixlore.dev>
In-Reply-To: <368389@nixpkgs.nixlore.dev>
References: <368389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368389#issuecomment-2577126377
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi given that the [upstream fix](https://git.skoll.ca/Skollsoft-Public/Remind/commit/ffa3b134379968ea40d3d2fea832238e7dbeff6a) is from 2 years ago I did not try to apply it as it is already contained in the source archive.

I'm logging build output using: `nix build -L .#remind` and see

```
…
remind> checking whether clang supports -flto=auto... yes
remind> checking whether clang supports -ffat-lto-objects... yes
…
```

I'm leaning towards creating a new PR that contains the proposed workaround above and updates remind to the recently published version [5.02.02](https://salsa.debian.org/dskoll/remind/-/tags/05.02.02). Would you agree that that is a viable path forward?

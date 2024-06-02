From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Sun, 02 Jun 2024 11:13:22 +0000
Message-ID: <316076.c2143806672@nixpkgs.nixlore.dev>
In-Reply-To: <316076@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#issuecomment-2143806672
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You previously had a `vendorHash` mismatch, but you seem to have fixed it as part of the `2.8.2`. That's good.
Now it actually builds :)

However, `2.8.3` will get released soon, so I'd propose to wait for it first.

We could merge `2.8.2` but that would leave us with an unnecessarily buggy version 🫣

> and thousands of force-pushes!

No worries, even thousands of force-pushes are fine.
Arguably GitHub does not handle it all too well, but nixpkgs decided to use force-pushes anyway, so that just how it is :)

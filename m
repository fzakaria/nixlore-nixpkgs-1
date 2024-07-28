From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sun, 28 Jul 2024 08:24:32 +0000
Message-ID: <324982.c2254392062@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2254392062
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both GDC and LDC are not worth the hassle anymore. Starting from DMD is still an option though (about optimizing DMD using LDC, we can still build the final DMD using the final LDC). It sounds like a bit of a mess but I think it can be done as long as https://github.com/NixOS/nixpkgs/commit/095ba4fdc3fe7dd5894833cd1446a2ad348ff39b is reverted.

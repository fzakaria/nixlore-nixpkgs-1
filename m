From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sun, 28 Jul 2024 07:43:26 +0000
Message-ID: <324982.c2254379626@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2254379626
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly not sure, sorry. I opened an LDC issue for you but I can't tell you whether the maintainers will want to support this case. If not, I quess it's either back to gdc bootstrap (possibly still easier to do via intermediate LDC versions though) or readding support for older LLVM modules. I honestly don't know which is easier and I won't hold it on you if you decide it's not worth the effort.

Regardless of what happens, I suggest committing the LDC compilation for dmd, because it means DMD is faster.

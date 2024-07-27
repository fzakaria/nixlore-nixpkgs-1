From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sat, 27 Jul 2024 08:16:08 +0000
Message-ID: <324982.c2254046833@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2254046833
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest LLVM supported by LDC 0.17 is LLVM 6, which was removed a while ago. Trying to bootstrap from the `dmd-cxx` branch of DMD and then bootstrap LDC using that.

From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sun, 28 Jul 2024 06:12:13 +0000
Message-ID: <324982.c2254358514@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2254358514
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit stuck here, I've just realised that DMD can only generate code for x86 CPUs which won't work for all platforms. On the other hand LDC 0.17 won't compile because it's too old. The `dmd-rewrite-last-cdmd` branch seems to contain DMD code without an LLVM backend, essentially an older version of DMD's `dmd-cxx`. What would you suggest?

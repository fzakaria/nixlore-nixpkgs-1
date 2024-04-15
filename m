From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Date: Mon, 15 Apr 2024 10:17:53 +0000
Message-ID: <304090.c2056467564@nixpkgs.nixlore.dev>
In-Reply-To: <304090@nixpkgs.nixlore.dev>
References: <304090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304090#issuecomment-2056467564
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably need to apply the patch on your current kernel to fix the issue or wait until the 6.9/6.10 kernel is released.

https://lists.freedesktop.org/archives/amd-gfx/2024-March/105680.html

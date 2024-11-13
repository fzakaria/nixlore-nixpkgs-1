From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: Add nvidia_egl_fence_wait.patch
Date: Wed, 13 Nov 2024 23:39:49 +0000
Message-ID: <355728.c2475044352@nixpkgs.nixlore.dev>
In-Reply-To: <355728@nixpkgs.nixlore.dev>
References: <355728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355728#issuecomment-2475044352
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I added the patch file and overlayed it onto monado but none of the packages that depend on it (Stardust and WiVRn) seem to actually utilize the patch directly

Stardust doesn't depend directly on monado IIRC. I'll look into WiVRn. Can I confirm you have `nixpkgs.config.cudaSupport = true;`?

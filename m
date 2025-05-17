From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add landlock, yama, and bpf defaults
Date: Sat, 17 May 2025 10:41:15 +0000
Message-ID: <407748.r2848236454@nixpkgs.nixlore.dev>
In-Reply-To: <407748@nixpkgs.nixlore.dev>
References: <407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407748#pullrequestreview-2848236454
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

can confirm at least landlock and bpf is back.
But for the record: this is still a bandaid fix!! We do not have a way to keep this in sync with kernels or the kernel config options that are in use. Ideally this'd not override (just add) things to kernel cli (which is not supported upstream), or we find a way to read (and expand) what is already defined in `boot.kernelPackages`.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

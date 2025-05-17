From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add landlock, yama, and bpf defaults
Date: Sat, 17 May 2025 13:46:09 +0000
Message-ID: <407748.c2888404956@nixpkgs.nixlore.dev>
In-Reply-To: <407748@nixpkgs.nixlore.dev>
References: <407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407748#issuecomment-2888404956
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or we find a way to read (and expand) what is already defined in `boot.kernelPackages`.

Afaik, there isn't an easy way to detect that. So we will have to adjust based on the kernel version.

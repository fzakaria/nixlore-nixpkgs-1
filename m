From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: build failure with older versions
Date: Thu, 16 May 2024 19:32:47 +0000
Message-ID: <311614.c2116038893@nixpkgs.nixlore.dev>
In-Reply-To: <311614@nixpkgs.nixlore.dev>
References: <311614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311614#issuecomment-2116038893
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildUBoot` builder is only intended to be used to target the current mainline U-Boot version. As such, patches can and should be applied outright. It also helps ensure they *do* continuously apply and do not  cause unexpected regressions for other systems.

I'm closing under the assumption that https://github.com/NixOS/nixos-hardware/pull/947 was the alternative fix for your issue.

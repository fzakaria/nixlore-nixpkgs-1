From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 22:49:25 +0000
Message-ID: <324911.c2299890243@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299890243
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t seem worth it to expend maintainer effort running Xen on ageing BIOS‐only hardware that likely lacks a lot of modern virtualization features. Something like Heads is the only setting in which I can imagine it making much sense, given the industry‐wide discontinuation of the Compatibility Support Module support in the past half‐decade and the lack of security support and mitigations in the decade‐plus‐old CPUs and firmwares that don’t support UEFI.

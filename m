From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 12:49:34 +0000
Message-ID: <320288.c2180589081@nixpkgs.nixlore.dev>
In-Reply-To: <320288@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#issuecomment-2180589081
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is better to use [assetions](https://nixos.org/manual/nixos/unstable/#sec-assertions-assetions) than mkIf.

Could you provide a rationale? I'm not opposed to it, but my rationale for using `mkIf` is twofold:

1. It simplifies configuration for multiple machines
2. The expected result of enabling the undervolt service with no arguments is nothing, not a compile-time error

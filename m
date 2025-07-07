From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: Add `onVMHost` attribute to all tests
Date: Mon, 07 Jul 2025 19:18:12 +0000
Message-ID: <423276.c3046275541@nixpkgs.nixlore.dev>
In-Reply-To: <423276@nixpkgs.nixlore.dev>
References: <423276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423276#issuecomment-3046275541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking about how to use this while developing for linux from darwin. Am I going to think about anything "cross" or am I thinking "native linux" instead? What I'm after is: Could `onVMHost` be misleading, depending on context? I understand "Host" to be the host-vs-guest for the VM - but there is also a Build/Host/Target "Host".

> and then build something like `(pkg.overrideAttrs someFunction).tests.nixos.onVMHost.aarch64-darwin` (where `pkg` is for Linux).

Also I wonder how this "is for linux" comes into play. How would this look like in practice, aka a full call? Just to get an idea of how confusing that might be.

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Fri, 07 Jun 2024 08:08:47 +0000
Message-ID: <317927.c2154318143@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2154318143
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the steps required to build a pnpm-based package are already convoluted enough to warrant a wrapper  😁 We can certainly expose those hooks for packages that need more fine-grained control, but we should have an equivalent of `buildNpmPackage` for simple use cases

From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Thu, 29 Jan 2026 17:19:12 +0000
Message-ID: <317927.c3819117676@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-3819117676
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Eveeifyeve](https://github.com/Eveeifyeve) You'll end up having completely different implementations for two builders separated by a single flag. That's a huge red flag to just make them separate.

First of all, I just think for the start it was a great design then until pnpm, yarn, deno, bun showed up, It became a really bad design. I wanted to eventually combine all of the builders to `buildJsPackage` that way we are not reduplicating code across builders such as `buildPnpmPackage` `buildBunPackage` `buildYarnPackage` & `buildDenoPackage` . But also the question is how can we do that without running into IFD...

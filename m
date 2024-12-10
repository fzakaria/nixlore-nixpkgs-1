From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Tue, 10 Dec 2024 16:08:34 +0000
Message-ID: <363932.r2492810782@nixpkgs.nixlore.dev>
In-Reply-To: <363932@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#pullrequestreview-2492810782
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for putting this together!

> I've not been able to make this work on Darwin yet. The lib builds, but the symbols are mangled incorrectly for Nginx to find them it seems. Upstream build infra doesn't really seem to support this any way.

Indeed - to date we've been focused on Linux exclusively in the upstream project. I think it's probably best to match that here until there's been time to invest in MacOS support upstream.

> I assume this just works on x86_64-linux, but haven't tested.

FWIW I tested both the derivation and the nixos test with success on my x86_64 Linux NixOS system.

Reviewed-by: cpu <cpu@users.noreply.github.com>

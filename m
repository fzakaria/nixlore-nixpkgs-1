From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeShellWrapper cannot be used with buildEnv when cross-compiling
Date: Sun, 21 Apr 2024 15:38:03 +0000
Message-ID: <305668.c2068088018@nixpkgs.nixlore.dev>
In-Reply-To: <305668@nixpkgs.nixlore.dev>
References: <305668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305668#issuecomment-2068088018
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to use `buildEnv` and `makeShellWrapper`from `callPackage`

I assume you meant "from `buildPackages`"? (since `nativeBuildInputs` is what would otherwise be called `depsBuildHost`)

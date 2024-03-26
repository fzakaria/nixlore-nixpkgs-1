From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Tue, 26 Mar 2024 19:38:18 +0000
Message-ID: <296237.c2021317456@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#issuecomment-2021317456
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe you could add `pkgs = import ../.. {};` to the let expression at the top of the file? that seems to be how other testing files do it. then you can just interpolate the package outPath into the expected string, like `"${pkgs.openssl.dev.outPath}/include` or whatever.

I made requested changes. Would you like me to test makeLibraryPath and makeBinPath too?

From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.arrow: fix for current CRAN version 14.0.0.2
Date: Wed, 21 Feb 2024 21:03:19 +0000
Message-ID: <289274.c1957924370@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274#issuecomment-1957924370
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not reproduce the build, it fails for me with a different error. I'm also not sure if patching is the correct way to handle this. I'd first try to override the version and hash of the pkgs.arrow without patching anything.

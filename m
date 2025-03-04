From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: marked as broken on 32-bit systems
Date: Tue, 04 Mar 2025 11:14:38 +0000
Message-ID: <386961.c2697157493@nixpkgs.nixlore.dev>
In-Reply-To: <386961@nixpkgs.nixlore.dev>
References: <386961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386961#issuecomment-2697157493
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/packages/firefox.nix#L28-L29

> since Firefox 60, build on 32-bit platforms fails with "out of memory".
> not in `badPlatforms` because cross-compilation on 64-bit machine might work.

I know the error message might be confusing however building Firefox on 32 bit platforms isn't supported

From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: webcord on nixos-23.05
Date: Sat, 11 Nov 2023 17:58:55 +0000
Message-ID: <266879.c1806878792@nixpkgs.nixlore.dev>
In-Reply-To: <266879@nixpkgs.nixlore.dev>
References: <266879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266879#issuecomment-1806878792
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output when you run `export NIXPKGS_ALLOW_INSECURE=1` before building the package? Because this does not look like a build failure. It most of all looks like the result of the package was marked vulnerable not long ago.

Or in general depending on how you build it configure it in one of the ways listed in the build log.

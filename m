From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 16:46:18 +0000
Message-ID: <299618.c2025666889@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2025666889
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some extra builder options for `makeDubPackage`. Previously it was only `dubFlags`, but now we have `dubFlags` `dubBuildFlags` and `dubTestFlags`.
I also added `combined*Deps` to factor out most of the string interpolation part from the script definition.

I created `pkgs/build-support/dlang/README.md` with a list of maintainers.

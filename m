From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: expose the webui as passthru
Date: Wed, 08 Jan 2025 04:55:55 +0000
Message-ID: <371246.c2576753586@nixpkgs.nixlore.dev>
In-Reply-To: <371246@nixpkgs.nixlore.dev>
References: <371246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371246#issuecomment-2576753586
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gdamjan Thanks for the PR! Happy to see another person care about this!
> 
> Im not familiar with this concept. Mind explaining it a bit more in detail? What it does, how it does it TLDR, how that is useful, etc

For information about the passthru pattern in general, see https://nixos.org/manual/nixpkgs/stable/#chap-passthru, mainly note that it's not gonna trigger a rebuild if it's changed, and wont affect the build of the package, so it's useful for making attributes like this available.

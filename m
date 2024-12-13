From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Fix on macOS
Date: Fri, 13 Dec 2024 12:46:59 +0000
Message-ID: <364757.c2541391424@nixpkgs.nixlore.dev>
In-Reply-To: <364757@nixpkgs.nixlore.dev>
References: <364757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364757#issuecomment-2541391424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO as a short term people can write this into their overlays but that change is really unexpected for anyone using nix-prefetch-git as it suddenly could behave slightly different than the package build which would be very hard to debug because no on is going to assume that it is using a forked package.

IMO we cannot merge this like that.

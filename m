From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify pkg.override and drv.overrideAttrs
Date: Tue, 12 Dec 2023 19:53:17 +0000
Message-ID: <295039.c1988794210@nixpkgs.nixlore.dev>
In-Reply-To: <295039@nixpkgs.nixlore.dev>
References: <295039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295039#issuecomment-1988794210
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dream2nix has a `deps` pattern that achieves this unification without loss.
In https://github.com/NixOS/nixpkgs/issues/273815 I propose to use that idea as well.

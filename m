From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sat, 26 Oct 2024 20:31:21 +0000
Message-ID: <330049.c2439728268@nixpkgs.nixlore.dev>
In-Reply-To: <330049@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#issuecomment-2439728268
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but eval isn't failing locally for me even using master

It will probably fail during `nix build -f pkgs/top-level/release.nix release-checks`

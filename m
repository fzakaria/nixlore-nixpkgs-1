From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.trivial-builders.references: provide passthru attributes and override interface on non-Linux platforms
Date: Wed, 27 Mar 2024 17:20:09 +0000
Message-ID: <273183.rc1541533573@nixpkgs.nixlore.dev>
In-Reply-To: <273183.rc1529963744@nixpkgs.nixlore.dev>
References: <273183@nixpkgs.nixlore.dev> <273183.rc1529963744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273183#discussion_r1541533573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix

Are you sure you need `meta.platforms`? If so, it can be added in `nixos/lib/testing/meta.nix`, or we could give that a `freeformType`.

- Fixing the overriding situation here: https://github.com/NixOS/nixpkgs/pull/299542

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.trivial-builders.references: provide passthru attributes and override interface on non-Linux platforms
Date: Mon, 25 Mar 2024 23:35:40 +0000
Message-ID: <273183.rc1538366592@nixpkgs.nixlore.dev>
In-Reply-To: <273183.rc1529963744@nixpkgs.nixlore.dev>
References: <273183@nixpkgs.nixlore.dev> <273183.rc1529963744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273183#discussion_r1538366592
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix

Unfortunately, the NixOS test modules do not provide an option to specify/expose `meta.platforms`, nor does the result derivation come with `overrideAttrs`.

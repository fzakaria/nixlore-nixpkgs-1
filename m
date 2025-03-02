From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: support `lib.extendMkDerivation`
Date: Sun, 02 Mar 2025 20:24:56 +0000
Message-ID: <385830.c2692890896@nixpkgs.nixlore.dev>
In-Reply-To: <385830@nixpkgs.nixlore.dev>
References: <385830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385830#issuecomment-2692890896
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through the diff, this PR seems to change the way `vendorHash` gets overridden. The build helpers previously supports `<php package>.overrideAttrs { vendorHash = <new hash>; }`, but now the overriding is only possible via overriding `composerVendor`.

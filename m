From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when using `swiftc` to build a derivation
Date: Thu, 07 Nov 2024 07:46:19 +0000
Message-ID: <354160.c2461534042@nixpkgs.nixlore.dev>
In-Reply-To: <354160@nixpkgs.nixlore.dev>
References: <354160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354160#issuecomment-2461534042
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think you need `swiftPackages.stdenv` to build Swift code right now, for reasons. (Not sure whether those reasons will remain reasons after we make Swift good or not. Ideally I’d like them to get unreasoned because overriding `stdenv` is a pain.)

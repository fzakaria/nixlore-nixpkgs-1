From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.2.0 -> 1.2.1
Date: Sat, 18 May 2024 20:44:55 +0000
Message-ID: <312699.c2118998848@nixpkgs.nixlore.dev>
In-Reply-To: <312699@nixpkgs.nixlore.dev>
References: <312699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312699#issuecomment-2118998848
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, looks like the NixOS tests failed, but `nix build .\#kanidm.passthru.tests.kanidm.driver && ./result/bin/nixos-test-driver` worked fine locally...

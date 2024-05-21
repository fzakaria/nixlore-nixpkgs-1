From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gonic.enable Fails nixos-rebuild
Date: Tue, 21 May 2024 08:00:20 +0000
Message-ID: <313254.c2122001394@nixpkgs.nixlore.dev>
In-Reply-To: <313254@nixpkgs.nixlore.dev>
References: <313254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313254#issuecomment-2122001394
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to configure the server with at least some `settings`, see: https://github.com/sentriz/gonic#configuration-options

I think the most minimal set is the one we use in the tests: https://github.com/NixOS/nixpkgs/blob/14e72f81d1422f5d7e7686705ca31f2e932094cf/nixos/tests/gonic.nix#L14

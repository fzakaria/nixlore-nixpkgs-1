From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Thu, 22 Aug 2024 15:46:33 +0000
Message-ID: <333788.c2305089674@nixpkgs.nixlore.dev>
In-Reply-To: <333788@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788#issuecomment-2305089674
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @infinisil, I wrote tests for configuration detection. I think you might be interested looking into it
it is available here: [permalink](https://github.com/amozeo/nixpkgs/tree/734b943e8261c7eb453f771ec479685c19bd5d3b), [latest](https://github.com/amozeo/nixpkgs/tree/pkgs/nixos-rebuild/test-configuration-detection), [permalink diff](https://github.com/infinisil/nixpkgs/compare/nixos-rebuild-improvements...amozeo:nixpkgs:734b943e8261c7eb453f771ec479685c19bd5d3b), [latest diff](https://github.com/infinisil/nixpkgs/compare/nixos-rebuild-improvements...amozeo:nixpkgs:pkgs/nixos-rebuild/test-configuration-detection)

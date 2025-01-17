From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cockpit parameter services.cockpit.port is not honored anymore
Date: Fri, 17 Jan 2025 23:49:04 +0000
Message-ID: <371245.c2599383146@nixpkgs.nixlore.dev>
In-Reply-To: <371245@nixpkgs.nixlore.dev>
References: <371245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371245#issuecomment-2599383146
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR [#374667](https://github.com/NixOS/nixpkgs/pull/374667) has been made. nixpkgs-review went fine afaiks.

nixpkgs-review does not run tests that are not in checkPhase, BTW I will take a look later
> 
> You mean [nixos/tests/cockpit.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/cockpit.nix)? I'm not familiar (yet) with running these tests manually. Would appreciate some help/hints.

Tests are exposed in pkgs.nixosTests, cockpit test is nixosTests.cockpit. It's a ordinary Nix derivation that spawns VMs so nothing fancy environment-wise.

EDIT1: yes, this is the file

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 14:28:39 +0000
Message-ID: <386857.c2866767373@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2866767373
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really think so, given the application checks `nixos-version` so all the nixos stuff only runs on the OS, _presumably_ if you were to run this package on a non-nixos machine with just the nixos package manager, it would just behave as normal, as it would try to run all the commands as it would on regular non-nixos OSs

Maybe you've misunderstood my question.

One question is: should there be code in the package that distinguishes between NixOS and non-NixOS.
Would `steam-run` work correctly on non-NixOS?

Another question is: If we want to distinguish between NixOS and non-NixOS, should the upstream application try to handle it itself.
IMO: NixOS specific code should be coming straight from patches provided by nixpkgs, upstream should not have to worry about it.

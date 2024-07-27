From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLinux: structuralize passthru.tests and kernelTests
Date: Sat, 27 Jul 2024 15:27:07 +0000
Message-ID: <287659.c2254178643@nixpkgs.nixlore.dev>
In-Reply-To: <287659@nixpkgs.nixlore.dev>
References: <287659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287659#issuecomment-2254178643
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the changes and resolved merge conflicts.

@roberth, I restructured the two test cases as version-does-not-dependent-on-patches-etc-nixos and version-does-not-dependent-on-patches-etc. I excluded the former by commenting it out and prefixing it with a wall of number signs (`#`), but I wonder if this is the desired way to make it into the attribute set. Could you help take a look?

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Sat, 30 May 2026 02:23:43 +0000
Message-ID: <307562.c4581342047@nixpkgs.nixlore.dev>
In-Reply-To: <307562@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#issuecomment-4581342047
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because `switch-to-configuration.pl` was replaced by `switch-to-configuration-ng`, which became [default in NixOS 24.11](https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.11-highlights) and `switch-to-configuration.pl` was [removed with NixOS 25.11](https://nixos.org/manual/nixos/stable/release-notes#sec-release-25.11-incompatibilities).

`switch-to-configuration-ng` still has the bug: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-4581319179

PR to fix it for that:

* https://github.com/NixOS/nixpkgs/pull/525813

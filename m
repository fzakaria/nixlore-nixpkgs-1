From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Sat, 20 Apr 2024 15:26:05 +0000
Message-ID: <305004.c2067706824@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2067706824
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this: <https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2066155280>
```
$ nix build github:viperML/nixpkgs-305004-repro#nixosConfigurations.default.config.system.build.toplevel
trace: warning: system.stateVersion is not set, defaulting to 24.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.

$ grep FLAKE result/etc/set-environment
export FLAKE="/etc/nixos"
```

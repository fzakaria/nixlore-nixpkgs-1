From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/nixosSystem: Deprecate unneeded arguments
Date: Fri, 05 Jul 2024 12:01:23 +0000
Message-ID: <305985.c2210751477@nixpkgs.nixlore.dev>
In-Reply-To: <305985@nixpkgs.nixlore.dev>
References: <305985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305985#issuecomment-2210751477
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

```nix
nix-repl> lib.nixosSystem { modules = [ ]; system = "x86_64-linux"; }                                             
trace: warning: nixpkgs.lib.nixosSystem was called with argument 'system', which is deprecated. Define nixpkgs.hostPlatform = "x86_64-linux"; in your configuration instead, if nixos-generate-config didn't already put it in hardware-configuration.nix for you.
{
  _type = "configuration";
  class = "nixos";
  config =
...
```

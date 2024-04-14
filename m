From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Sun, 14 Apr 2024 09:22:14 +0000
Message-ID: <271508.c2053980222@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-2053980222
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to rebuild my config(was working before), got:

```
         at /nix/store/b58jld7i8gjic1nrg1p01zj0k3n18139-nixos-23.11/nixos/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'advcpmv' has been removed, as it is not being actively maintained and break recent coreutils.

 ```
 
 What's the suggested resolution here?

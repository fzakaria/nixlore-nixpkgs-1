From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magic-wormhole
Date: Fri, 12 Jul 2024 04:04:41 +0000
Message-ID: <325854.c2224453327@nixpkgs.nixlore.dev>
In-Reply-To: <325854@nixpkgs.nixlore.dev>
References: <325854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325854#issuecomment-2224453327
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current nix flake update gives same error on unstable build.
without magic-wormhole, build success.
```
error:
       … while calling the 'head' builtin

         at /nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: magic-wormhole-transit-relay-0.2.1 not supported for interpreter python3.

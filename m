From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 19 Jul 2025 10:35:21 +0000
Message-ID: <329496.r3035326099@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#pullrequestreview-3035326099
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/merge#nixosTests.lemurs-xorg
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/6klvc6d3qim079897i691jimk704p4rk-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path '/nix/store/6klvc6d3qim079897i691jimk704p4rk-source/nixos/tests/lemurs/common/user-account.nix' does not exist
```
Also in other tests too.

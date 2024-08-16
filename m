From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Fri, 16 Aug 2024 19:46:02 +0000
Message-ID: <317496.c2294116427@nixpkgs.nixlore.dev>
In-Reply-To: <317496@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#issuecomment-2294116427
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: undefined variable 'system'

       at /dev/shm/nixpkgs-review/pr-317496/nixpkgs/nixos/tests/kafka/base.nix:100:7:

           99|     '';
          100|   }) { inherit system; });
             |       ^
          101|
```

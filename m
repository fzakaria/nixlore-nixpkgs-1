From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.125.3 -> 1.125.6
Date: Tue, 28 Jan 2025 10:57:02 +0000
Message-ID: <377427.c2618662038@nixpkgs.nixlore.dev>
In-Reply-To: <377427@nixpkgs.nixlore.dev>
References: <377427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377427#issuecomment-2618662038
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a FOD failure:

```
error: build of '/nix/store/kcd3zf5g094gw75fndxnw7llqx2j05cm-immich-geodata.drv' on 'ssh://root@xxxx' failed: hash mismatch in fixed-output derivation '/nix/store/kcd3zf5g094gw75fndxnw7llqx2j05cm-immich-geodata.drv':
        likely URL: (unknown)
         specified: sha256-GhZ6Os10okIIn2swgA5KYnxrO2z3CAf8luT0+AJvekU=
            got:    sha256-QnDkaqJbOpaROXZRtr1nLJxtd70YULEuNqLlwgN/9lY=
```

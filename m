From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.132.3 -> 1.133.1
Date: Sun, 25 May 2025 17:29:21 +0000
Message-ID: <409815.c2907960417@nixpkgs.nixlore.dev>
In-Reply-To: <409815@nixpkgs.nixlore.dev>
References: <409815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409815#issuecomment-2907960417
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/yvdwsb2cmqnwhvxdkgf032w6z9nsyknd-immich-geodata.drv':
        likely URL: (unknown)
         specified: sha256-aaYuonswVn0KV+zKq4NCMAJTZA2XFQwTlUUtqp057FA=
            got:    sha256-TiqUyYre3gGv3yJMoh6B+RZWu1AiMpgSZSW16NTI+Eg=
```
geodata seems to have changed out from under us again

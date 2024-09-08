From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sun, 08 Sep 2024 21:01:00 +0000
Message-ID: <338264.c2336822575@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2336822575
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and x86_64-linux https://github.com/NixOS/nixpkgs/pull/338264/checks?check_run_id=29843977119
```
error: hash mismatch in fixed-output derivation '/nix/store/74jfak0rz8f12ykbvm8fbq8bl8sipgqk-bazel_deps.drv':
         specified: sha256-xW+KZIsOGrDV7WIcg/elHpFEmfs1TfFky3bVqCdWr9k=
            got:    sha256-P3AvZq3cUon0KtJhOY0iiLJItLNUyAfcufeJo+YZQ48=
```
notably with a different value, so output is either platform-dependent and/or time-dependent

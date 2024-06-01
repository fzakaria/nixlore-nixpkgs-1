From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trunk-ng: 0.17.11 -> 0.17.16
Date: Sat, 01 Jun 2024 15:43:00 +0000
Message-ID: <276488.c2143492075@nixpkgs.nixlore.dev>
In-Reply-To: <276488@nixpkgs.nixlore.dev>
References: <276488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276488#issuecomment-2143492075
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank when building `trunk-ng` locally from `master` on `aarch64-darwin` I now get a hash mismatch, the hash I get is the same as the `linux` one. What could be going (wr)on(g) here?
What could be the reasons for the cargoHash to differ on the platforms?

```sh
error: hash mismatch in fixed-output derivation '/nix/store/9z7gdhxxi1zhih0mz924sakwacqzkfk0-trunk-ng-0.17.16-vendor.tar.gz.drv':
         specified: sha256-TwpGw3LH3TmZSbC4DkoOYpQdOpksXXoAoiacyZAefTU=
            got:    sha256-AivISmT/r8xa/vSXUN8sU7z67t1hcyMQM+t6oXmIOhU=
```

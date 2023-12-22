From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: update src hash after re-release of 1.8.0
Date: Fri, 22 Dec 2023 00:54:21 +0000
Message-ID: <275828.r1793825567@nixpkgs.nixlore.dev>
In-Reply-To: <275828@nixpkgs.nixlore.dev>
References: <275828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275828#pullrequestreview-1793825567
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On staging-next got

```
error: hash mismatch in fixed-output derivation '/nix/store/xyivj7m48knglbs51vkxr3hpknw8hh2g-source.drv':
         specified: sha256-tZ5HwTKM7uJ4QGUYc4tDD0xbv/9aU/rQjCHWu9QAb9s=
            got:    sha256-JV65VuEPJBrADsGviBnE6EgZmbqJ4Z4qli6cAfUMmkw=
error: 1 dependencies of derivation '/nix/store/fqsvbpg8w4lzbv9p1pz33c1k9bw7g384-svt-av1-1.8.0.drv' failed to build
```

Which match the changes on this PR.

Comment with diff: https://github.com/NixOS/nixpkgs/pull/273751#issuecomment-1866390717

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>

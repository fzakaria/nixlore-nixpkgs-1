From: "sevillaarvin" <sevillaarvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build devenv version 0.6.3
Date: Mon, 08 Apr 2024 14:36:48 +0000
Message-ID: <302274.c2042925303@nixpkgs.nixlore.dev>
In-Reply-To: <302274@nixpkgs.nixlore.dev>
References: <302274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302274#issuecomment-2042925303
X-GitHub-Login: sevillaarvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install devenv before? If you installed via:

```nix
        (import (fetchTarball https://install.devenv.sh/latest)).default
```

perhaps you can change it directly to:

```nix
        (import (fetchTarball https://codeload.github.com/cachix/devenv/legacy.tar.gz/refs/tags/v0.6.3)).default
```

Not sure if it will work though.

EDIT: Just tried it and it works for me.

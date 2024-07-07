From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: 202402 -> 202405
Date: Sun, 07 Jul 2024 13:53:07 +0000
Message-ID: <321143.c2212458679@nixpkgs.nixlore.dev>
In-Reply-To: <321143@nixpkgs.nixlore.dev>
References: <321143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321143#issuecomment-2212458679
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/lmr9v0wlgrm41zb9cgwvqlj7mg43b7zw-source.drv':
         specified: sha256-7vNodHocwqQiO0ZXtqo8lEOFyt8JkFHcAathEhrKWE0=
            got:    sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=
```

OVMF does not build anymore.

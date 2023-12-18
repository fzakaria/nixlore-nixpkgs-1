From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Mon, 18 Dec 2023 13:56:48 +0000
Message-ID: <269182.c1860568696@nixpkgs.nixlore.dev>
In-Reply-To: <269182@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#issuecomment-1860568696
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hash mismatch on aarch64-linux

```
error: hash mismatch in fixed-output derivation '/nix/store/ffjdgad8fznc5wvagxpxda48ma5wc7gs-kiwitalk-pnpm-deps-0.5.1.drv':
         specified: sha256-LJPjWNpVfdUu8F5BMhAzpTo/h6ax7lxY2EESHj5P390=
            got:    sha256-N1K4pV5rbWmO/KonvYegzBoWa6TYQIqhQyxH/sWjOJQ=
```

I tried building locally on x86_64-linux which succeeded, so the mismatch is not due to timing.

Does pnpm fetch platform-specific binaries or artifacts?

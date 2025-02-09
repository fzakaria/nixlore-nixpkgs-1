From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: on darwin, move app bundle into Applications folder and add wrapper at bin/ut1999 so `nix run` can start the app
Date: Sun, 09 Feb 2025 22:38:07 +0000
Message-ID: <380727.r2604477302@nixpkgs.nixlore.dev>
In-Reply-To: <380727@nixpkgs.nixlore.dev>
References: <380727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380727#pullrequestreview-2604477302
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for accepting the patch I proposed, @dwt, much appreciated.
With the latest changes to this PR I succeeded in running ut1999 on `aaarch64-darwin` directly:

```sh
/usr/bin/env NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/pull/380727/merge#ut1999
```

Reviewed-by: afh <afh@users.noreply.github.com>

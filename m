From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Sat, 10 May 2025 02:29:33 +0000
Message-ID: <404903.c2868237394@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#issuecomment-2868237394
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC-style formatting is now expected for `nixpkgs`, but you're currently using a different formatter. Please use [nixfmt](https://github.com/NixOS/nixfmt) instead.

IIRC, you can run either of the following commands:

```sh
cd ../work/nixpkgs && nix fmt pkgs/by-name/gy/gysmo/package.nix
# or
nix run nixpkgs#nixfmt-rfc-style pkgs/by-name/gy/gysmo/package.nix
```

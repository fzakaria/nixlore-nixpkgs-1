From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Tue, 15 Jul 2025 12:59:33 +0000
Message-ID: <425219.c3073504771@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3073504771
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix shell 'github:euank/nixpkgs?ref=anki-25-07-2#anki'
error: hash mismatch in fixed-output derivation '/nix/store/amhr85b1jy7s9vxz19b55sk68l3cqd8c-anki-uv-deps-25.07.2.drv':
         specified: sha256-mHgA4hlJVoGvudhXo9iJNLG9k4ckgmeR694w+22a7w8=
            got:    sha256-OpfMuBJdE+ntDrQDQ2y7FkzRXISFT0dk2lahd/a8E60=
error: 1 dependencies of derivation '/nix/store/667v4dg8hfiky1y2nwck7ra66kjb1w7a-anki-25.07.2.drv' failed to build
```

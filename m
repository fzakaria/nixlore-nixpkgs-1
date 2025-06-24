From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Tue, 24 Jun 2025 14:33:21 +0000
Message-ID: <419421.c3000750561@nixpkgs.nixlore.dev>
In-Reply-To: <419421@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#issuecomment-3000750561
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/2vf4hn0g1nknvy7ygrh82h36vl91qf8x-source.drv':
         specified: sha256-DwMrj71CODRbx1QzNj9LuaCmZ+1kllH+0XkVv5jlSaU=
            got:    sha256-tGbdr/Ll2lwzPA7s3PDePaFCFL4i1ES9GLm+a6Zfeg4=
error: Cannot build '/nix/store/af765ncnwh2q86fq6fbx7s3cfw2ww4q6-isle-portable.drv'.
```
That is strange. The source fod has different hashes on Darwin?

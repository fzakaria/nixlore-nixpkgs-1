From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.can: Rename to python-can
Date: Mon, 12 Aug 2024 06:20:43 +0000
Message-ID: <334041.c2283186495@nixpkgs.nixlore.dev>
In-Reply-To: <334041@nixpkgs.nixlore.dev>
References: <334041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334041#issuecomment-2283186495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alias:

```
      pkgs/tools/security/gallia/default.nix:30:5:
```

`nix-env -qaP --out-path -f .` would help here.

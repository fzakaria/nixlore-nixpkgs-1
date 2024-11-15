From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Fri, 15 Nov 2024 23:03:18 +0000
Message-ID: <356298.c2480103930@nixpkgs.nixlore.dev>
In-Reply-To: <356298@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#issuecomment-2480103930
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error memo:

---

## Steps to reproduce
1. Run `nix-build` with below `default.nix`
```nix
{
  pkgs ?
    import
      (builtins.fetchTarball "https://github.com/haruki7049/nixpkgs/archive/9b8f5ee278a58a5ae505e9697e66b30daa1c0414.tar.gz")
      { },
}:

pkgs.mitra
```

## `nix-shell -p nix-info --run "nix-info -m"`

```txt
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/63lvc59rjz075kb1f11xww2x2xqpw1pn-source`
```

Error log: https://gist.github.com/haruki7049/6330d7b6867c2d847561c3f22da9fb34

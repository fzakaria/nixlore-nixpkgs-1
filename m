From: "imcom" <imcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Fri, 24 May 2024 08:32:47 +0000
Message-ID: <312692.c2128927691@nixpkgs.nixlore.dev>
In-Reply-To: <312692@nixpkgs.nixlore.dev>
References: <312692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312692#issuecomment-2128927691
X-GitHub-Login: imcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/0kl2p60mvnpscnza21p8583sz3f60jxf-source`
```

I believe it is not about Kitty. I cannot switch my `home-manager` now.

```
error: Package ‘python3.11-k5test-0.10.4’ in /nix/store/0kl2p60mvnpscnza21p8583sz3f60jxf-source/pkgs/development/python-modules/k5test/default.nix:45 is marked as broken, refusing to evaluate.
```

This is so frustrating ...

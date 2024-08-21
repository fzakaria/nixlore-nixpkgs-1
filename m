From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.streamlit
Date: Wed, 21 Aug 2024 18:53:47 +0000
Message-ID: <323727.c2302750017@nixpkgs.nixlore.dev>
In-Reply-To: <323727@nixpkgs.nixlore.dev>
References: <323727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323727#issuecomment-2302750017
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am having the same problem here:
```error: ipython-genutils-0.2.0 not supported for interpreter python3.12```

Even tho there is a `ipython-genutils` python 3.12 package
according to [nixos.org](https://search.nixos.org/packages?channel=24.05&show=python312Packages.ipython-genutils&from=0&size=50&sort=relevance&type=packages&query=ipython-genutils)
Metadata:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.3999.c42fcfbdfeae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

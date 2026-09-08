From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Tue, 08 Sep 2026 16:27:19 +0000
Message-ID: <367564.c5588444657@nixpkgs.nixlore.dev>
In-Reply-To: <367564@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#issuecomment-5588444657
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the tests fail to evaluate for me:

```
[nix-shell:~/.cache/nixpkgs-review/pr-367564]$ nix eval -f nixpkgs wine.tests.wine.winePackages-base
«error: Refusing to evaluate package 'qemu-for-vm-tests-11.1.0' in /home/david/.cache/nixpkgs-review/pr-367564/nixpkgs/pkgs/by-name/qe/qemu/package.nix:450 because it is not available on the requested hostPlatform:
  hostPlatform.system = "i686-linux"
[...]
```

I'm not sure how important this is.

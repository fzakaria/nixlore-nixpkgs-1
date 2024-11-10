From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Sun, 10 Nov 2024 10:59:12 +0000
Message-ID: <321129.c2466687782@nixpkgs.nixlore.dev>
In-Reply-To: <321129@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#issuecomment-2466687782
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When applying my upstream patch it works:

![Working version field in about page](https://scrumplex.rocks/img/1731236297_Aish5p.png)

```nix
  patches = [
    # https://github.com/vgmtrans/vgmtrans/pull/567
    (fetchpatch2 {
      name = "fix-version-string.patch";
      url = "https://github.com/vgmtrans/vgmtrans/commit/5ad8a60a19476d2ae9a7c409b83ab6d5e1ff827f.patch?full_index=1";
      hash = "sha256-I5ykYzj3tUBQ2e3TAnCm5Ry1Hmmi2IVneFQCe5/JV/A=";
    })
  ];
```

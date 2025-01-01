From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.5.2 -> 2.5.3
Date: Wed, 01 Jan 2025 21:48:25 +0000
Message-ID: <363765.c2567156763@nixpkgs.nixlore.dev>
In-Reply-To: <363765@nixpkgs.nixlore.dev>
References: <363765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363765#issuecomment-2567156763
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openjpeg update failed tests in `staging` on `x86_64-linux` as:

```
$ nix build --no-link -f. -L openjpeg
...
openjpeg> The following tests FAILED:
openjpeg>       561 - NR-ENC-X_4_2K_24_185_CBR_WB_000.tif-15-compare_dump2base (Failed)
openjpeg>       566 - NR-ENC-X_5_2K_24_235_CBR_STEM24_000.tif-16-compare_dump2base (Failed)
openjpeg>       571 - NR-ENC-X_6_2K_24_FULL_CBR_CIRCLE_000.tif-17-compare_dump2base (Failed)
openjpeg>       576 - NR-ENC-X_4_2K_24_185_CBR_WB_000.tif-18-compare_dump2base (Failed)
openjpeg>       581 - NR-ENC-X_5_2K_24_235_CBR_STEM24_000.tif-19-compare_dump2base (Failed)
openjpeg>       586 - NR-ENC-X_6_2K_24_FULL_CBR_CIRCLE_000.tif-20-compare_dump2base (Failed)
openjpeg> Errors while running CTest
```

Did it work for you?

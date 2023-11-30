From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Thu, 30 Nov 2023 11:26:33 +0000
Message-ID: <261138.c1833577434@nixpkgs.nixlore.dev>
In-Reply-To: <261138@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#issuecomment-1833577434
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/lck9qzmmpvlpr7wy7k9z04gxpsxlsfdb-remove_missing_FFTW3LibraryDepends.patch.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/FFTW/fftw3/pull/338/commits/ef180a2d1f188d7583a5719cfda8928fcee4a19e.patch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 406
       > error: cannot download remove_missing_FFTW3LibraryDepends.patch from any mirror
       For full logs, run 'nix log /nix/store/lck9qzmmpvlpr7wy7k9z04gxpsxlsfdb-remove_missing_FFTW3LibraryDepends.patch.drv'.
error: 1 dependencies of derivation '/nix/store/0cyvks1av7f331gk1b66znc11xwy4lbr-fftw-double-3.3.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yiyncfhma7cmw8zwghlsvwmfr120binf-fftw-single-3.3.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rh7af2q9lf9vm9xi3049v2xyb46ddyfi-krita-5.2.0.drv' failed to build
```

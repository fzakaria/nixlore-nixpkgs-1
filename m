From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .
Date: Sun, 20 Apr 2025 17:49:42 +0000
Message-ID: <397569.c2817272455@nixpkgs.nixlore.dev>
In-Reply-To: <397569@nixpkgs.nixlore.dev>
References: <397569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397569#issuecomment-2817272455
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building edusong from this feature branch, I got the "hash mismatch" error.

```console
❯ NIXPKGS_ALLOW_UNFREE=1 nix build github:NixOS/nixpkgs?ref=refs/pull/397569/head#edusong --no-link --print-out-paths -L --impure
trace: Unfree package edusong found.
edusong> trying https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/eduSong_Unicode.zip
edusong>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
edusong>                                  Dload  Upload   Total   Spent    Left  Speed
edusong> 100 13.8M  100 13.8M    0     0   586k      0  0:00:24  0:00:24 --:--:-- 1287k
edusong> unpacking source archive /build/eduSong_Unicode.zip
error: hash mismatch in fixed-output derivation '/nix/store/a81kgs2w860p6krrnraqrygnf9fslpk8-edusong-4.0.drv':
         specified: sha256-W7/lRS7aUpAevveaqKpmkjHnYzEXhr/CGlMOyfz5K1k=
            got:    sha256-4NBnwMrYufeZbgSiD2fAhe4tuy0aAA5u9tWwjQQjEQk=
error: 1 dependencies of derivation '/nix/store/a4m5llilzllcj28y07crd8g3h5v7brya-edusong-4.0.drv' failed to build
```

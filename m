From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: 0.2.0 -> 0.3.1, generate language files via lrelease
Date: Sat, 05 Apr 2025 17:47:01 +0000
Message-ID: <396022.c2781014194@nixpkgs.nixlore.dev>
In-Reply-To: <396022@nixpkgs.nixlore.dev>
References: <396022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396022#issuecomment-2781014194
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, what are you trying? Want to post the diff here?

trying to get the hash, i set a temp hash and built... im able to get the hash for 0.3.0 but not for 0.3.1
`      > trying https://github.com/TechxArtisanStudio/Openterface_QT/archive/v0.3.1.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/nb7mjmj413l4bfffqr1y5klq2g4l92bf-source.drv'.
error: 1 dependencies of derivation '/nix/store/p6cr9ja95i4bpq6n950pfzwgrirww2xf-openterface-qt-0.3.1.drv' failed to build`

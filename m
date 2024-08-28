From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoofdpi: init at 0.10.12
Date: Wed, 28 Aug 2024 10:19:45 +0000
Message-ID: <337795.c2314917133@nixpkgs.nixlore.dev>
In-Reply-To: <337795@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795#issuecomment-2314917133
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg sent:
```Shell
       > trying https://github.com/xvzc/SpoofDPI/archive/0.10.12.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix-store -l /nix/store/4mhwd9k846msmx5531kq5nd2la02r848-source.drv'.
error: 1 dependencies of derivation '/nix/store/wknkgwmz7pyf5ir8zbc2yk0gy68ixcp2-SpoofDPI-0.10.12-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/8py9f8bg203zvr3y83ijd6idfcjwi1d2-SpoofDPI-0.10.12.drv' failed to build
```

i'll run `nixpkgs-review` after work.

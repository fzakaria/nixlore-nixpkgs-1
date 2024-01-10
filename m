From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 10 Jan 2024 07:47:59 +0000
Message-ID: <267311.c1884342971@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1884342971
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PR, next error:
```
error: cannot download cross_build_mysql.diff from any mirror
building '/nix/store/a4mxkza5v8rvxjc9446aj32cqxym0d47-crontabs.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/0jx5728jmsaza29mj1z0s5z82iacqcll-avahi-0.8.tar.gz
error: builder for '/nix/store/v80rzmgkhsn9mb403z99hpwc9f63i4m4-cross_build_mysql.diff.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://sources.debian.org/data/main/q/qtbase-opensource-src/5.15.11%2Bdfsg-1/debian/patches/cross_build_mysql.diff
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   265    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cross_build_mysql.diff from any mirror
       For full logs, run 'nix log /nix/store/v80rzmgkhsn9mb403z99hpwc9f63i4m4-cross_build_mysql.diff.drv'.

```

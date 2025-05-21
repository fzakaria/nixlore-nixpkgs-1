From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 16:54:06 +0000
Message-ID: <409441.c2898624437@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898624437
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ps aux | grep xdg-desktop-portal-cosmic`

```
user     2742  0.0  0.6 1395120 97404 tty1    Sl+  18:41   0:00 /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic
user     4626  0.0  0.0   6824  2592 pts/0    S+   18:52   0:00 /nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin/grep --color=auto xdg-desktop-portal-cosmic
```
Seems running to me

From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Fri, 18 Oct 2024 15:17:09 +0000
Message-ID: <349079.c2422711111@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2422711111
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing eval for me with nixpkgs-review:

```
       error: attribute 'swig' missing
       at /home/lun/.cache/nixpkgs-review/pr-349079/nixpkgs/pkgs/top-level/gnuradio-packages.nix:25:7:
           24|       qwt
           25|       swig
             |       ^
           26|     ;
```

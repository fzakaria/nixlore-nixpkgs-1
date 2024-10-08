From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Tue, 08 Oct 2024 09:53:50 +0000
Message-ID: <325566.c2399394056@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#issuecomment-2399394056
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build:
```
error: builder for '/nix/store/xqx91k2hvv3nr99qz15g8c1j0923gcvf-source.drv' failed with exit code 1;
       last 18 log lines:
       >
       > trying https://github.com/mydumper/mydumper/archive/refs/tags/v0.16.3-6
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying .tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: .tar.gz
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: .tar.gz
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: .tar.gz
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: .tar.gz
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/xqx91k2hvv3nr99qz15g8c1j0923gcvf-source.drv'.
error: 1 dependencies of derivation '/nix/store/1ll46j0ixhd3i4ckdpp11371bd1f5py6-mydumper-0.16.3-6.drv' failed to build

```

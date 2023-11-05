From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine can't load OpenGL if its called from /nix/store
Date: Sun, 05 Nov 2023 04:30:32 +0000
Message-ID: <265560.c1793633148@nixpkgs.nixlore.dev>
In-Reply-To: <265560@nixpkgs.nixlore.dev>
References: <265560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265560#issuecomment-1793633148
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the result of `whereis wine`?

```console
$ whereis wine
wine: /nix/store/mfzx380brvpi0zmkd8iyc1q3bjyn2pal-user-environment/bin/wine
$ ls -l /nix/store/mfzx380brvpi0zmkd8iyc1q3bjyn2pal-user-environment/bin/wine
lrwxrwxrwx 2 root root 70 Jan  1  1970 /nix/store/mfzx380brvpi0zmkd8iyc1q3bjyn2pal-user-environment/bin/wine -> /nix/store/1n7xw1sw000d95bqrchqx8cpmqjzsvbk-home-manager-path/bin/wine
$ ls -l /nix/store/1n7xw1sw000d95bqrchqx8cpmqjzsvbk-home-manager-path/bin/wine
lrwxrwxrwx 5 root root 74 Jan  1  1970 /nix/store/1n7xw1sw000d95bqrchqx8cpmqjzsvbk-home-manager-path/bin/wine -> /nix/store/kvrn6d5q93fkngc2f30jc10z5rldnfh2-wine-wow-8.17-staging/bin/wine
```

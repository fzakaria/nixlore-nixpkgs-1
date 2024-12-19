From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2024-09 -> 2024-12
Date: Thu, 19 Dec 2024 21:25:45 +0000
Message-ID: <366594.c2555800867@nixpkgs.nixlore.dev>
In-Reply-To: <366594@nixpkgs.nixlore.dev>
References: <366594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366594#issuecomment-2555800867
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/5y7k5ymnl64dzah74ijyzm0vl6v32p4h-eclipse-SDK-4.34-linux-gtk-aarch64.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/eclipse/downloads/drops4/R-4.34-202411021800/eclipse-SDK-4.34-linux-gtk-aarch64.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download eclipse-SDK-4.34-linux-gtk-aarch64.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/5y7k5ymnl64dzah74ijyzm0vl6v32p4h-eclipse-SDK-4.34-linux-gtk-aarch64.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/fidvzakxgn73hnm8dl21ig94cgdqsr2m-eclipse-sdk-4.34.drv' failed to build
[1/5/20 built (1 failed), 446 copied (2635.0/2636.8 MiB), 791.3 MiB DL] building eclipse-dsl-2024-12-R-li
```

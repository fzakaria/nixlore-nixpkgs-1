From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: 1.0.4 -> 1.0.5
Date: Wed, 10 Jul 2024 17:46:03 +0000
Message-ID: <326152.c2221106788@nixpkgs.nixlore.dev>
In-Reply-To: <326152@nixpkgs.nixlore.dev>
References: <326152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326152#issuecomment-2221106788
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM Fails to build on `aarch64-darwin` 🙏🏻 

```
error: builder for '/nix/store/gxy8pzh8725dqf1yvf1glv3msjqi8crb-Proton.Mail-darwin--ARCH--1.0.5.zip.drv' failed with exit code 1;
       last 10 log lines:
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
       >
       > trying https://github.com/ProtonMail/inbox-desktop/releases/download/1.0.5/Proton.Mail-darwin-%ARCH%-1.0.5.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > error: cannot download Proton.Mail-darwin--ARCH--1.0.5.zip from any mirror
       For full logs, run 'nix log /nix/store/gxy8pzh8725dqf1yvf1glv3msjqi8crb-Proton.Mail-darwin--ARCH--1.0.5.zip.drv'.
```

The URL seems to be incorrect (?)

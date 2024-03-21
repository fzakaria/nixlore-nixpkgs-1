From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Thu, 21 Mar 2024 13:49:31 +0000
Message-ID: <297721.c2012357314@nixpkgs.nixlore.dev>
In-Reply-To: <297721@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#issuecomment-2012357314
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs on  mihomo-webuis [$]
❯ nix build .#yacd --option substitute false

nixpkgs on  mihomo-webuis [$] took 19s
❯ ls result/
 _headers                           CNAME                  registerSW.js   yacd-128.png
 apple-touch-icon-precomposed.png   index.html             sw.js           yacd.ico
 assets                             manifest.webmanifest   yacd-64.png

nixpkgs on  mihomo-webuis [$]
❯ nix build .#metacubexd --option substitute false

nixpkgs on  mihomo-webuis [$]
❯ ls result/
 apple-touch-icon-180x180.png   index.html                  pwa-512x512.png
 assets                         manifest.webmanifest        registerSW.js
 env-vars                       maskable-icon-512x512.png   sw.js
 favicon.ico                    pwa-64x64.png               workbox-3e911b1d.js
󰕙 favicon.svg                    pwa-192x192.png
```

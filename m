From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Sat, 20 Jan 2024 12:33:10 +0000
Message-ID: <280525.c1902083192@nixpkgs.nixlore.dev>
In-Reply-To: <280525@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#issuecomment-1902083192
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the feeling that it's an unrelated issue. Going to merge it as it is.

```
          449|   */
          450|   functionArgs = f:
             |                  ^
          451|     if f ? __functor

       error: getting status of '/private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/by-name/po/polylux2pdfpc': No such file or directory

Cannot nix-instantiate `polylux2pdfpc.passthru.tests' because:
error: attribute 'polylux2pdfpc' in selection path 'polylux2pdfpc.passthru.tests' not found
```

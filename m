From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Sat, 25 Nov 2023 00:36:10 +0000
Message-ID: <269756.c1826168532@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1826168532
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking out one commit before https://github.com/NixOS/nixpkgs/pull/264903 shows that it's not the cause, the error is a bit different though 

```
qttranslations> Error: detected mismatched Qt dependencies:
qttranslations>     /nix/store/9j2lnzf3r4z6dkn961p1vxgbiw1acvh3-qtbase-5.15.10-dev
qttranslations>     /nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev
```

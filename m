From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Thu, 16 Jan 2025 15:52:24 +0000
Message-ID: <374246.c2596088564@nixpkgs.nixlore.dev>
In-Reply-To: <374246@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#issuecomment-2596088564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `opencv` and almost `opencv.tests` on `x86_64-linux`.
I only get this error after a few minutes of the test suite running:
```
/nix/store/gahml1l0j4dy1l5jh6v3hcp0lr9y6db3-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 181: /nix/store/3wjiqxjwf3gsp78nm9k98m85mlfgyxn0-opencv-4.11.0-package_test
s/opencv_test_gapi: No such file or directory
```

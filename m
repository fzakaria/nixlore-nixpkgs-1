From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] python3Packages: Fix and document the removal of the local `.overrideAttrs` attribute
Date: Wed, 20 Nov 2024 01:54:46 +0000
Message-ID: <357196.c2487153729@nixpkgs.nixlore.dev>
In-Reply-To: <357196@nixpkgs.nixlore.dev>
References: <357196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357196#issuecomment-2487153729
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg reports the build failure of `python311.scikit-image.tests.all-tests` on the `arrch64-linux` platform.

After testing the build using nixbuild.net ([build log](https://nixbuild.net/builds/3456907?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgx-iixgYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEIv_0gESJAgAEiCkOHhyCakTK-iZ1KbOe-jydvGAGW6xLZPHxX7gSEmb3RpARyafnswjgO9-d2eSgxj6U5hpe6SBgherXhj5S-1Y9oCgOaIMilJpQxRoJq6bMAakQQA3kCsEFHG5pBbzob-aCCIiCiDJyr3j--bcg2htVdMj6T25AQU_ylc0sGT2F7ESL98Yhw==)), the test case's build failure was already presented in commit 68b78645b485176babf8353dfff1511c659b858 before #333670 broke its evaluation. As a result, this is not a regression of these PR series.

Cc: @yl3dy (`python3Packages.scikit-image` maintainer)

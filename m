From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: rm broken tests with cudaSupport
Date: Thu, 07 Aug 2025 11:45:40 +0000
Message-ID: <382920.c3163800032@nixpkgs.nixlore.dev>
In-Reply-To: <382920@nixpkgs.nixlore.dev>
References: <382920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382920#issuecomment-3163800032
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates on this?

`rapidocr-onnxruntime` seems to be breaking quite a few derivations. Maybe we can use @pluiedev's [patch](https://github.com/NixOS/nixpkgs/pull/408208/files#diff-44c3e5b1a8c25eb71fffdb99f59720132c5e530c7747f762c2510c07859c6bdeR104) to just disable the checks.

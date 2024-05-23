From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 18:23:40 +0000
Message-ID: <313773.c2127784562@nixpkgs.nixlore.dev>
In-Reply-To: <313773@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#issuecomment-2127784562
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any particularly suitable targets to test build?

This failed when I originally fixed it for `23.11`:
```
$ nix build -f . pkgsCross.aarch64-multiplatform.aws-sdk-cpp --sandbox --print-out-paths
```

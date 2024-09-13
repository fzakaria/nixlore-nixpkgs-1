From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: make compile again with latest bazel
Date: Fri, 13 Sep 2024 15:49:35 +0000
Message-ID: <341609.c2349265748@nixpkgs.nixlore.dev>
In-Reply-To: <341609@nixpkgs.nixlore.dev>
References: <341609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341609#issuecomment-2349265748
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the @NixOS/bazel  maintainerss know how the fixed derivations can be made more stable between bazel and or java versions.

The problem before this PR :  The previously working derivation is that it baked-in apparently older paths:

```
ERROR: /build/output/external/googletest~1.14.0.bcr.1/BUILD.bazel:80:11: Compiling googletest/src/gtest.cc failed: The include path '/nix/store/59flqcj6x3dxiwjavxkwrycamg0482yb-openjdk-21.0.3+9/include' references a path outside of the execution root.
```

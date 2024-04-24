From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: use build-time version to generate manpage
Date: Wed, 24 Apr 2024 19:45:09 +0000
Message-ID: <306620.c2075715623@nixpkgs.nixlore.dev>
In-Reply-To: <306620@nixpkgs.nixlore.dev>
References: <306620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306620#issuecomment-2075715623
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes cross-compile

How did you test? I'm still getting failures:

```
$ gh pr checkout 306620
$ nix-build -A pkgsCross.armv7l-hf-multiplatform.cert-viewer
[...]
Building subPackage .
fork/exec /build/go-build1820111614/b001/exe/cert-viewer: exec format error
```

(And I verified that this cross-compilation worked on the commit before https://github.com/nixos/nixpkgs/pull/306249.)

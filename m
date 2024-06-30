From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Sun, 30 Jun 2024 18:47:09 +0000
Message-ID: <321920.c2198648515@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2198648515
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely: https://github.com/bazelbuild/rules_python/blob/49c4dc8239d8d1f8dfab765f6c65750786fd32f5/internal_deps.bzl#L77

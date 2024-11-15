From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Fri, 15 Nov 2024 11:09:56 +0000
Message-ID: <355723.c2478580261@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2478580261
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still need the patch?

I'm not really sure either, but I've had experiences where bazel builds ok once, but fails in subsequent builds (due to hash changes). The PR you linked seems to imply that.

Can you try clearing your cache and rebuilding it to see if it works?

> fcit5-mozc is the only package explicitly depending on bazel_7

Yes for now. fcitx5-mozc doesn't actually need bazel 7 right now, but it will be a hard requirement for both fcitx5-mozc and mozc on the next version bump (because it uses `local.bzl`).

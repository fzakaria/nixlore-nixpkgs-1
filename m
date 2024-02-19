From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 7 PATH issues
Date: Mon, 19 Feb 2024 14:03:22 +0000
Message-ID: <289505.c1952518466@nixpkgs.nixlore.dev>
In-Reply-To: <289505@nixpkgs.nixlore.dev>
References: <289505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289505#issuecomment-1952518466
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a reproducer: https://github.com/malt3/bazel-path-issues-nix

This is a simplified form of the rules_oci [`oci_image`](https://github.com/bazel-contrib/rules_oci/blob/16d1c1fdee099b3a8f2f33eaa8c34585807fa797/oci/private/image.bzl#L94-L206) rule.

From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Sun, 23 Jun 2024 20:54:40 +0000
Message-ID: <314680.c2185320613@nixpkgs.nixlore.dev>
In-Reply-To: <314680@nixpkgs.nixlore.dev>
References: <314680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314680#issuecomment-2185320613
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I'll prepare a PR that uses `overrideAttrs` to add [these changes](https://github.com/lromor/nixpkgs/blob/ea780cab3a9393d2e15927c9903023fc86f99df4/pkgs/build-support/build-bazel-package/default.nix) as least invasive solution.

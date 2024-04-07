From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: fix build with cudaSupport
Date: Sun, 07 Apr 2024 14:47:53 +0000
Message-ID: <293768.rc1554990376@nixpkgs.nixlore.dev>
In-Reply-To: <293768.rc1554988920@nixpkgs.nixlore.dev>
References: <293768@nixpkgs.nixlore.dev> <293768.rc1554988920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293768#discussion_r1554990376
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix

That has been fixed in #291874. Here's a rebased version https://github.com/autrimpo/nixpkgs/commit/05dedd387f3e8f40f1e9470a1eab51d67aea4ce7

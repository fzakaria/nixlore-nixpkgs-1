From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sun, 09 Feb 2025 05:22:54 +0000
Message-ID: <364362.rc1948011597@nixpkgs.nixlore.dev>
In-Reply-To: <364362.rc1911969923@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.rc1911969923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1948011597
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt b/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt

I was told (I do not remember by who) that vendoring patches is preferred for branches or commits which are not long-lived (like PRs) because they are liable to change (force-push) or disappear (deletion). I think vendoring is good in this case, because I'll probably make changes to the PR if NVIDIA requests them...

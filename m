From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sat, 18 Jan 2025 18:46:52 +0000
Message-ID: <364362.rc1921129487@nixpkgs.nixlore.dev>
In-Reply-To: <364362.rc1911969923@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.rc1911969923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1921129487
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt b/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt

It is, with some simplifications and corrected to mark the headers as sources so they're properly found when exported, among other things.

I guess ideally I'd just upstream it.

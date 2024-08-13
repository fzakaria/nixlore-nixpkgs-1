From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Tue, 13 Aug 2024 09:33:29 +0000
Message-ID: <329836.rc1714981550@nixpkgs.nixlore.dev>
In-Reply-To: <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1714981550
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch

This patch shouldn't be necessary any longer? https://github.com/pytorch/pytorch/issues/108931 https://github.com/Skylion007/pytorch/commit/62becc58deb50542e0119b93fb1d59a5f05489bc

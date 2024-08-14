From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Wed, 14 Aug 2024 17:57:10 +0000
Message-ID: <329836.rc1717348811@nixpkgs.nixlore.dev>
In-Reply-To: <329836.rc1714981550@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.rc1714981550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1717348811
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch

Long-term: I'd try to upstream a patch that puts this bs behind a guard (`PYTORCH_INSTALL_VENDORED_CMAKE_MODULES` or something)
Short-term: yes, I suppose it's OK that you just patch out the installs if you don't want to bother with the guards... although the guard patch would be probably even smaller. Your call

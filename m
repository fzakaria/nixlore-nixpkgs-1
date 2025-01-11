From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sat, 11 Jan 2025 11:41:21 +0000
Message-ID: <364362.rc1911969923@nixpkgs.nixlore.dev>
In-Reply-To: <364362.patch.10c193946760@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.patch.10c193946760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1911969923
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt b/pkgs/development/cuda-modules/cudnn-frontend/CMakeLists.txt

Is this https://github.com/NVIDIA/cudnn-frontend/blob/ee971b18ee428ff55b444ac93876cfbd377d304f/CMakeLists.txt? Why do we have to vendor it, and if we do how do we appropriately attribute it

CC @ConnorBaker

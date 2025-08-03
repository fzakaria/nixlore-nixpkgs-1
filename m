From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove CUDA 11?
Date: Sun, 03 Aug 2025 19:36:10 +0000
Message-ID: <396522.c3148653907@nixpkgs.nixlore.dev>
In-Reply-To: <396522@nixpkgs.nixlore.dev>
References: <396522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396522#issuecomment-3148653907
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave an overview of the remaining users in https://github.com/NixOS/nixpkgs/pull/342112 and they all looked easy to deal with except for TensorFlow. Hopefully more have not been added since. DCGM might need patching to mirror its CUDA 10 drop for 11. `tensorflow-bin` is default now and the source build is very outdated, so it can presumably be marked as broken. I don’t know if there has been movement on the PRs to bring the source build up to date. (It also depends on an EOL Bazel which should really be dropped.)

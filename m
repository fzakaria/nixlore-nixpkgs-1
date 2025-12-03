From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Wed, 03 Dec 2025 19:09:05 +0000
Message-ID: <419597.c3608395042@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3608395042
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my question was more about the deprecation message specifically. Given that there are legitimate uses of --gpus (which is the whole point of this issue, right?) it seems like virtualisation.docker.enableNvidia shouldn't be deprecated, if it's needed for those use cases, and the deprecation warning should be removed?

Based on https://github.com/NVIDIA/nvidia-container-toolkit/issues/335#issuecomment-3541471912, we are signaling our users that despite `--gpus` is expected to work, CDI should be used instead. It's a soft deprecation warning as it's where the upstream project is moving.

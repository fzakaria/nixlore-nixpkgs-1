From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 10:45:04 +0000
Message-ID: <290979.c1962325368@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1962325368
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why, have we seen any failures?

As per PR description: `podman run --device=nvidia.com/gpu=all -d -p 11434:11434 --name ollama ollama/ollama` does not work with GPU acceleration without  this PR.

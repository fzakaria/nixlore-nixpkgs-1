From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sat, 22 Jun 2024 21:48:36 +0000
Message-ID: <293857.c2184200681@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184200681
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teto @ereslibre We need to figure out if upstream ever actually intended to deploy their wrapper as $prefix/bin/docker. AFAIU this "issue" might actually be the correct behaviour.

I might be missing something, because the history is not completely clear to me, but I **think** it was never intended to replace the Docker CLI, but be installed as a runtime wrapper, configured in `/etc/docker/daemon.json` (https://github.com/NVIDIA/nvidia-docker/tree/2bf9c3455d030af0d47cb980262e75154017cd65).

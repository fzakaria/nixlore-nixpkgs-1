From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Wed, 19 Jun 2024 01:33:39 +0000
Message-ID: <293857.c2177355590@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2177355590
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In what version of nixpkgs/NixOS are you?

nixos-unstable (24.11)

> What do you want to achieve by running nvidia-docker manually?

run gpu-powered container for deep learning related stuff

> docker version

Docker version 24.0.9, build v24.0.9

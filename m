From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Fri, 21 Jun 2024 19:51:25 +0000
Message-ID: <293857.c2183363368@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2183363368
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sophronesis I can reproduce this issue if you don't set `virtualisation.docker.package = pkgs.docker_25`, and use Docker 24.

Please, let's keep this issue focused on the docker CLI contamination, and open a new issue if you face a different problem.

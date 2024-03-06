From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Wed, 06 Mar 2024 22:08:45 +0000
Message-ID: <293857.c1981889204@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-1981889204
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont know enough about the space to propose a solution. If the package is broken, maybe mark it as broken.
My inner child would rename the executable in postInstall `mv $out/bin/docker $out/bin/docker-but-not-docker`.

NB: Thanks for all you do for nixpkgs. I've been looking into LLM + nvidia and your PRs keep coming up.

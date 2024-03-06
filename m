From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Wed, 06 Mar 2024 23:05:10 +0000
Message-ID: <293857.c1982005494@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-1982005494
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My inner child would rename the executable in postInstall mv $out/bin/docker $out/bin/docker-but-not-docker.

I'm not sure if what they do is intentional

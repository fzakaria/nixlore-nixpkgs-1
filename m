From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Fri, 26 Jul 2024 15:27:06 +0000
Message-ID: <293857.c2253000379@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2253000379
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created https://github.com/NixOS/nixpkgs/pull/330197 to fix this shadowing. We can follow up on that PR, also please, give a heads up if you find out that anything is missing/wrong.

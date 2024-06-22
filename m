From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sat, 22 Jun 2024 19:08:29 +0000
Message-ID: <293857.c2184158500@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184158500
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jl1990 also depending on your version of nixpkgs your error could be fixed by https://github.com/NixOS/nixpkgs/issues/305312#issuecomment-2072995801

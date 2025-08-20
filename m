From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker build does not work
Date: Wed, 20 Aug 2025 13:46:57 +0000
Message-ID: <317765.c3206416492@nixpkgs.nixlore.dev>
In-Reply-To: <317765@nixpkgs.nixlore.dev>
References: <317765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317765#issuecomment-3206416492
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me on NixOS unstable. I only used `virtualisation.docker.enable = true;`.
`docker build` throws `docker: unknown command: docker buildx` for a `Dockerfile`, but `docker compose build` works just fine...

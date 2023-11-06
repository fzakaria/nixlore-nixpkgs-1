From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Mon, 06 Nov 2023 18:53:05 +0000
Message-ID: <264633.c1795928746@nixpkgs.nixlore.dev>
In-Reply-To: <264633@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#issuecomment-1795928746
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like GH only allows granting "write" in fork PRs on private repositories.
Also, we could avoid running the build on every run by having the docker image built and pushed to a registry and referencing it as eg. `image: docker://ghcr.io/nix-community/label-approved:...` in the action.yml.

From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose v1 fails to bring up any compose file with podman v5.0
Date: Thu, 25 Apr 2024 11:59:34 +0000
Message-ID: <306398.c2077014202@nixpkgs.nixlore.dev>
In-Reply-To: <306398@nixpkgs.nixlore.dev>
References: <306398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306398#issuecomment-2077014202
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing something similar for GitLab runner. Reverting podman to <5 works around the problem.

> ERROR: Failed to remove network for build
> ERROR: Preparation failed: Error response from daemon: runtime error: index out of range [0] with length 0 (docker.go:935:0s)

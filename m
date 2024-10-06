From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.319.1 -> 2.320.0
Date: Sun, 06 Oct 2024 08:48:39 +0000
Message-ID: <346347.c2395353146@nixpkgs.nixlore.dev>
In-Reply-To: <346347@nixpkgs.nixlore.dev>
References: <346347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346347#issuecomment-2395353146
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not strictly against it, but as far as I understand the Dockerfile has nothing to do with the [VM images of the GitHub-hosted runners](https://github.com/actions/runner-images). They include tons of preinstalled software and we obviously don't want to include all that software for the NixOS module. If we add the tools mentioned, the question immediately arises as to why other programs are not important as well. Therefore, I'd rather refer people to [`services.github-runners.<name>.extraPackages`](https://search.nixos.org/options?channel=unstable&show=services.github-runners.%3Cname%3E.extraPackages&from=0&size=100&sort=relevance&type=packages&query=services.github-runners.%3Cname%3E.extraPackages).

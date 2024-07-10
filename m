From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 10 Jul 2024 06:47:05 +0000
Message-ID: <318015.c2219689959@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2219689959
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @pinpox for running `nixpkgs-review`! Many of the new packages are built again because `electron` is changed in this PR due to the above commented change. Other then that, the packages that I directly changed to use the hooks (those that appear in the commit log) have been tested by myself.

That `redisinsight` seems suspicious, I'll test shortly if that is failed on `master` as well. The Hydra web interface (and `hydra-check` as well) don't show this job... ( https://hydra.nixos.org/eval/1807565?filter=redisinsight )

I also fixed the merge conflict.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 06:26:47 +0000
Message-ID: <318015.rc1632644964@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438660@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632644964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh

> Are you planning to use this hook in the existing functionality, too? Otherwise I am afraid that they might diverge in the future.

I don't understand. The existing functionality vs which other functionality?

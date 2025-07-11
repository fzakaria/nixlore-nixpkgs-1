From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: 24.2.5 -> 24.2.7
Date: Fri, 11 Jul 2025 18:25:01 +0000
Message-ID: <421091.c3063303842@nixpkgs.nixlore.dev>
In-Reply-To: <421091@nixpkgs.nixlore.dev>
References: <421091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421091#issuecomment-3063303842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the failure for aarch64-linux expected? if so, please consider marking the package as broken on that platform.

Once you either fix it or mark it as broken, you should be able to merge these update PRs yourself via the merge bot, too, because ofborg will start passing for that platform.

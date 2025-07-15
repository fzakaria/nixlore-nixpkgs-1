From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Tue, 15 Jul 2025 23:39:18 +0000
Message-ID: <422276.c3076073875@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276#issuecomment-3076073875
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one side effect of the git dependency is the update script fails `prefetch-npm-deps`

The error is
>Error: Git dependency node_modules/@emmetio/css-parser contains install scripts, but has no lockfile, which is something that will probably break. Open an issue if you can't feasibly patch this dependency out, and we'll come up with a workaround.
If you'd like to attempt to try to use this dependency anyways, set `forceGitDeps = true`.

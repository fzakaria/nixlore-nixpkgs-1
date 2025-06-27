From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.5.1 -> 2025.6.0
Date: Fri, 27 Jun 2025 13:16:31 +0000
Message-ID: <420516.c3013051205@nixpkgs.nixlore.dev>
In-Reply-To: <420516@nixpkgs.nixlore.dev>
References: <420516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420516#issuecomment-3013051205
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually cloned the repo and ran `npm ci --ignore-scripts` in the apps/cli directory.

In 2025.5.1, the root node_modules directory gets generated, but I don't get an apps/cli/node_modules directory.

In 2025.6.0, apps/cli/node_modules gets generated, and the only thing inside is the `open` package.
This is what we see from the error logs.

In the current `main` branch, even more things get placed under `apps/cli/node_modules`:
(define-lazy-prop, is-docker, is-wsl, open)

I am not yet sure what is going on

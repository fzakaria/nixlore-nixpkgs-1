From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: update pnpm
Date: Wed, 04 Jun 2025 01:00:12 +0000
Message-ID: <412931.c2937920674@nixpkgs.nixlore.dev>
In-Reply-To: <412931@nixpkgs.nixlore.dev>
References: <412931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412931#issuecomment-2937920674
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@setchy Thanks for checking the PR.

> the gitify version also needs bumping ...

I believe the version is updated in the following PR #412727.

> ... along with ensuring it uses the production builds instead of development builds (for OAuth SSO)

I was not aware of the OAuth variables passed at build time. I do not think adding secrets in the build process is handled well in nix, so maybe it is worth adding the pre-packaged version of gitify as `gitify-bin`?

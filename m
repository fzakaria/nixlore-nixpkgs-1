From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 09:39:29 +0000
Message-ID: <355053.r2429053257@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#pullrequestreview-2429053257
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty good, though I wouldn't feel comfortable to merge this because I don't know the `yarn config set`tings in `yarnBerryConfigHook` but they looks pretty reasonable.

From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Wed, 04 Jun 2025 04:04:18 +0000
Message-ID: <413747.c2938388546@nixpkgs.nixlore.dev>
In-Reply-To: <413747@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#issuecomment-2938388546
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review! It's been awhile since I've written an upstream package and haven't seen these new `dependencies`, `build-system`, etc patterns. Will look into them and update the PR accordingly.

TODO:
- [x] new release for API package with relaxed conjure-python-client dependency
- [x] new release for nominal with relaxed deps
- [x] point at nominal github tag
- [x] remove relax deps hooks

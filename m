From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: use go1.23
Date: Tue, 08 Oct 2024 21:48:33 +0000
Message-ID: <347220.r2355604038@nixpkgs.nixlore.dev>
In-Reply-To: <347220@nixpkgs.nixlore.dev>
References: <347220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347220#pullrequestreview-2355604038
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 347220` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- discourse
- discourseAllPlugins

  16 packages built:

- buf
- dart-sass
- dart-sass.pubcache
- gitlab
- gitlab-ee
- ignite-cli
- jekyll
- jsonnet
- jsonnet.doc
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- shopware-cli

discourse is already broken on master

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>

From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang: add support for the `gcflags` attribute
Date: Mon, 30 Sep 2024 14:41:17 +0000
Message-ID: <277609.c2383405001@nixpkgs.nixlore.dev>
In-Reply-To: <277609@nixpkgs.nixlore.dev>
References: <277609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277609#issuecomment-2383405001
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, otoh I am still interested in not setting `"-s"` and `"-w"` at the package level to make debugging easier. You were saying that we could add them from `pkgs/build-support/go/package.nix` depending on `dontStrip` instead?

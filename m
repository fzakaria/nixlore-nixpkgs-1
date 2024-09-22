From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix neovim tests
Date: Sun, 22 Sep 2024 23:12:41 +0000
Message-ID: <343769.rc1770655165@nixpkgs.nixlore.dev>
In-Reply-To: <343769.rc1770650612@nixpkgs.nixlore.dev>
References: <343769@nixpkgs.nixlore.dev> <343769.rc1770650612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343769#discussion_r1770655165
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -1,4 +1,13 @@
> -# run tests by building `neovim.tests`
> +/*
> +run tests by building `neovim.tests`
> +
> +some
> +

not really :o . Fixed.

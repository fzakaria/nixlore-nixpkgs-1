From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix neovim tests
Date: Sun, 22 Sep 2024 22:42:51 +0000
Message-ID: <343769.rc1770650612@nixpkgs.nixlore.dev>
In-Reply-To: <343769.patch.0fc790f4ccd2@nixpkgs.nixlore.dev>
References: <343769@nixpkgs.nixlore.dev> <343769.patch.0fc790f4ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343769#discussion_r1770650612
X-GitHub-Login: GaetanLepage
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

Was this left out on purpose ?

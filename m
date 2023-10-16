From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update
Date: Mon, 16 Oct 2023 21:36:57 +0000
Message-ID: <261262.c1765317801@nixpkgs.nixlore.dev>
In-Reply-To: <261262@nixpkgs.nixlore.dev>
References: <261262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261262#issuecomment-1765317801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can't manage to build `vimPlugins.sg-nvim`: [sourcegraph/sg.nvim#163](https://github.com/sourcegraph/sg.nvim/issues/163)
> 
> The error message looks like it's it tried to use perl (but failed because it's not in $PATH) when building openssl from source because they started using the vendored version of openssl in [sourcegraph/sg.nvim@e9c09ed](https://github.com/sourcegraph/sg.nvim/commit/e9c09ed953568b36409188ac19e819d1bd71229e). Setting `env.OPENSSL_NO_VENDOR = true;` should be able to fix the build.

Done !

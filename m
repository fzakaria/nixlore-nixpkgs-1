From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix ruby provider warning
Date: Thu, 21 Nov 2024 15:51:29 +0000
Message-ID: <357902.rc1852397290@nixpkgs.nixlore.dev>
In-Reply-To: <357902.rc1852355872@nixpkgs.nixlore.dev>
References: <357902@nixpkgs.nixlore.dev> <357902.rc1852355872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357902#discussion_r1852397290
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
> @@ -1,13 +1,23 @@
> [...]
>      source = {
>        remotes = ["https://rubygems.org"];
> -      sha256 = "1a5adcb7bwan09mqhj3wi9ib52hmdzmqg7q08pggn3adibyn5asr";
> +      sha256 = "1a5fsgchkpcca4wf3pipbb2jbj523l7fbaq37j10cr0yymwlkc7z";
>        type = "gem";
>      };
> -    version = "1.7.2";
> +    version = "1.7.5";

> Should they be separate PR or separate commits? I can do separate commits easy enough I guess?

Just separate commits to indicate one is adding a dependency to silence warnings and another to bump the version to latest release.

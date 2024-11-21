From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix ruby provider warning
Date: Thu, 21 Nov 2024 16:08:42 +0000
Message-ID: <357902.rc1852427969@nixpkgs.nixlore.dev>
In-Reply-To: <357902.rc1852355872@nixpkgs.nixlore.dev>
References: <357902@nixpkgs.nixlore.dev> <357902.rc1852355872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357902#discussion_r1852427969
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

> I dont know what happens if I manually downgrade it without changing bundled with is the issue XD

Bundled with looks like just metadata for explaining the version the command was run with.

From: "elliottneilclark" <elliottneilclark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: 0.21.1 -> 0.21.3
Date: Wed, 22 May 2024 17:07:25 +0000
Message-ID: <313735.rc1610362356@nixpkgs.nixlore.dev>
In-Reply-To: <313735.rc1610356769@nixpkgs.nixlore.dev>
References: <313735@nixpkgs.nixlore.dev> <313735.rc1610356769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313735#discussion_r1610362356
X-GitHub-Login: elliottneilclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
> @@ -4,12 +4,13 @@
> [...]
> +  version = "0.21.3";
>    src = fetchFromGitHub {
>      owner = "elixir-lsp";
>      repo = "elixir-ls";
>      rev = "v${version}";
> -    hash = "sha256-OBLSj1nqv/p1FYg7DapCnr4EU2EW51MQM+YnZqDkcB4=";
> +    hash = "sha256-IzHvJQ7UdGXFeSyNYKeHlDuY/o1y/E4fM+lG3t9J2HM=";
> +

> Is `fetchSubmodules` really necessary?

Just looked and there are no submodules in elixir-ls. Testing locally seems the same.

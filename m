From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 21 Sep 2025 09:13:14 +0000
Message-ID: <416148.rc2366140787@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2366093155@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2366093155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2366140787
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  # cannot use .test, since traefik catches that
> +  domain = "nixos.eu";
> +in
> +{
> +  # This test is a basic one, the true test is quite complicated and
> +  # is still under active development. It is currently held up by upstream,
> +  # and will be pushed along with the refactor

re-added

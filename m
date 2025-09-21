From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 21 Sep 2025 08:26:08 +0000
Message-ID: <416148.rc2366093155@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2366093155
X-GitHub-Login: SigmaSquadron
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

Why was the pebble DNS server and the other machines removed? The only thing that wasn't working was the database changes and the privateClient, for obvious reasons, but keeping our private DNS here would benefit future refactors.

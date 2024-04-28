From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] credo: init at 1.7.4
Date: Sun, 28 Apr 2024 21:10:59 +0000
Message-ID: <290445.rc1582393863@nixpkgs.nixlore.dev>
In-Reply-To: <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev> <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445#discussion_r1582393863
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, fetchFromGitHub
> +, makeWrapper
> +, beamPackages
> +, elixir
> +, erlang
> +, rebar3
> +, ...

is this needed?
```suggestion
```

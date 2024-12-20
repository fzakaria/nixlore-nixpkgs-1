From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Fri, 20 Dec 2024 08:22:09 +0000
Message-ID: <366645.rc1893618822@nixpkgs.nixlore.dev>
In-Reply-To: <366645.patch.737936028e41@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev> <366645.patch.737936028e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#discussion_r1893618822
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/1.18.nix b/pkgs/development/interpreters/elixir/1.18.nix
> @@ -0,0 +1,8 @@
> +{ mkDerivation }:
> +mkDerivation {
> +  version = "1.18.0";
> +  sha256 = "sha256-fT3J8h2uuJ+dSR58kwlUkN023yFlmTwq2/O12KbjJc4=";
> +  # https://hexdocs.pm/elixir/1.17.3/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp

```suggestion
  # https://hexdocs.pm/elixir/1.18.0/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
```

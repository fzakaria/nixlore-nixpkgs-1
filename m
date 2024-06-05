From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: erlang_25 -> erlang_27
Date: Wed, 05 Jun 2024 01:11:35 +0000
Message-ID: <316795.rc1626798658@nixpkgs.nixlore.dev>
In-Reply-To: <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
References: <316795@nixpkgs.nixlore.dev> <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316795#discussion_r1626798658
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -17,7 +17,7 @@ in
>  {
>    beamLib = callPackage ../development/beam-modules/lib.nix { };
>  
> -  latestVersion = "erlang_25";
> +  latestVersion = "erlang_27";

```suggestion
  latestVersion = "erlang_27";
```
This should happen, but it's necessary to test/adapt the downstream packages.

I was doing it at #317311 but I decided to postpone it. So feel free to continue here.

Suggestions of downstream packages: elixir_10-elixir_16, rebar3, lfe, rabbitmq-server, akkoma, livebook, gleam, plausible, mobilizon, pleroma, etc

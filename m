From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add capacities.io
Date: Sat, 14 Dec 2024 19:07:44 +0000
Message-ID: <365228.rc1885359761@nixpkgs.nixlore.dev>
In-Reply-To: <365228.patch.c361efe93690@nixpkgs.nixlore.dev>
References: <365228@nixpkgs.nixlore.dev> <365228.patch.c361efe93690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365228#discussion_r1885359761
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capacities.io/package.nix b/pkgs/by-name/ca/capacities.io/package.nix
> @@ -0,0 +1,16 @@
> +{
> +  appimageTools,
> +  fetchurl
> +}:
> +let
> +  pname = "capacities.io";

```suggestion
  pname = "capacities-io";
```
Using periods in `pname` will cause issues when parsing the packageset without quotes.

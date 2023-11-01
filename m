From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 15:02:25 +0000
Message-ID: <264717.rc1378920034@nixpkgs.nixlore.dev>
In-Reply-To: <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev> <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#discussion_r1378920034
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste-classic/package.nix b/pkgs/by-name/ce/celeste-classic/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +let
> +  directory = if practiceMod then "CELESTE*Practice*" else "CELESTE";
> +  srcbin = if practiceMod then "celeste_practice_mod" else "celeste";
> +  outbin = if practiceMod then "celeste-classic-pm" else "celeste-classic";
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = outbin;
> +  version = "1.0";

We are told this is:
```suggestion
  version = "unstable-2020-12-08";
```
…by hovering on the "2 years ago" text.

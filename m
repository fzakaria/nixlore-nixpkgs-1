From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Mon, 02 Feb 2026 17:43:05 +0000
Message-ID: <411196.rc2755528337@nixpkgs.nixlore.dev>
In-Reply-To: <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2755528337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule {
> +  pname = "CalCLI";

```suggestion
  pname = "calcli";
```
attr and pname should ideally match and we no longer capitalize package names to make them easier to be discovered.

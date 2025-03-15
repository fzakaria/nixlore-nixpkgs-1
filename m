From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python3Packages.posting: init at 2.5.4
Date: Sat, 15 Mar 2025 09:48:53 +0000
Message-ID: <381460.rc1996703065@nixpkgs.nixlore.dev>
In-Reply-To: <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev> <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460#discussion_r1996703065
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
> @@ -0,0 +1,112 @@
> +{
> +  buildPythonPackage,
> +  hatchling,
> +  pkgs,
> +  fetchFromGitHub,
> +  python3Packages,

```suggestion
  httpx,
      textual-autocomplete,
      openapi-pydantic,
      click,
      xdg-base-dirs,
      click-default-group,
      pyperclip,
      pyyaml,
      pydantic-settings,
      python-dotenv,
      watchfiles,
      rich,
      toml,
      pydantic,
      typer,
```
Using python3Packages in python-modules is not allowed.

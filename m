From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Tue, 19 Nov 2024 08:31:09 +0000
Message-ID: <354279.rc1847890020@nixpkgs.nixlore.dev>
In-Reply-To: <354279.patch.a1ad26ef9c86@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.patch.a1ad26ef9c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1847890020
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -17,12 +18,14 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "biolab";
> +    repo = "orange-widget-base";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-tWo8vwC8xLA2ZKeab2GqpXGdlHhaqOT9wu1efqSHZSg=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  };

  dependencies = [
```

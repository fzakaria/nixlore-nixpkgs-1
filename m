From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteo-qt: init at 3.4
Date: Sat, 02 Nov 2024 13:37:17 +0000
Message-ID: <343502.rc1826570587@nixpkgs.nixlore.dev>
In-Reply-To: <343502.patch.377462189133@nixpkgs.nixlore.dev>
References: <343502@nixpkgs.nixlore.dev> <343502.patch.377462189133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343502#discussion_r1826570587
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "meteo-qt";
> +  version = "3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "dglent";
> +    repo = "meteo-qt";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

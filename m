From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic-exporter: init at 0.2.5
Date: Tue, 16 Jul 2024 09:17:27 +0000
Message-ID: <290452.rc1679048721@nixpkgs.nixlore.dev>
In-Reply-To: <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
References: <290452@nixpkgs.nixlore.dev> <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290452#discussion_r1679048721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "maxim-mityutko";
> +    repo = "borgmatic-exporter";
> +    sha256 = "sha256-SgP1utu4Eqs9214pYOT9wP0Ms7AUQH1A3czQF8+qBRo=";

```suggestion
    owner = "maxim-mityutko";
    repo = "borgmatic-exporter";
    rev = "v${version}";
    hash = "sha256-SgP1utu4Eqs9214pYOT9wP0Ms7AUQH1A3czQF8+qBRo=";
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clldutils: 3.21.0 -> 3.24.2
Date: Sun, 29 Jun 2025 06:10:25 +0000
Message-ID: <420728.rc2173608992@nixpkgs.nixlore.dev>
In-Reply-To: <420728.patch.074b33389834@nixpkgs.nixlore.dev>
References: <420728@nixpkgs.nixlore.dev> <420728.patch.074b33389834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420728#discussion_r2173608992
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bibtexparser/2.nix b/pkgs/development/python-modules/bibtexparser/2.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "bibtexparser";
> +  version = "2.0.0b8";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sciunto-org";
> +    repo = "python-${pname}";

```suggestion
    repo = "python-bibtexparser";
```

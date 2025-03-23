From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openfga-sdk: init at 0.9.1
Date: Sun, 23 Mar 2025 10:43:27 +0000
Message-ID: <391096.rc2009074421@nixpkgs.nixlore.dev>
In-Reply-To: <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
References: <391096@nixpkgs.nixlore.dev> <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391096#discussion_r2009074421
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openfga-sdk/default.nix b/pkgs/development/python-modules/openfga-sdk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "openfga-sdk";
> +  version = "0.9.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "openfga";
> +    repo = "python-sdk";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
`rev` should only be used for commits

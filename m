From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Wed, 06 Nov 2024 15:04:56 +0000
Message-ID: <353183.rc1831186017@nixpkgs.nixlore.dev>
In-Reply-To: <353183.patch.44fc6841e9b6@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.patch.44fc6841e9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1831186017
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  pname = "docling-parse";
> +  version = "2.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DS4SD";
> +    repo = "docling-parse";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

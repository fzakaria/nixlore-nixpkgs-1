From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arxiv-latex-cleaner: init at 1.0.5
Date: Thu, 24 Oct 2024 06:52:59 +0000
Message-ID: <301137.rc1814375191@nixpkgs.nixlore.dev>
In-Reply-To: <301137.patch.28a9476fbc2a@nixpkgs.nixlore.dev>
References: <301137@nixpkgs.nixlore.dev> <301137.patch.28a9476fbc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301137#discussion_r1814375191
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix b/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pillow
> +, pyyaml
> +, regex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "arxiv-latex-cleaner";
> +  version = "1.0.5";

```suggestion
  version = "1.0.8";
```

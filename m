From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 18 Jan 2025 14:23:22 +0000
Message-ID: <365111.rc1921077452@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1921077452
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "py7zr";
> +  version = "0.22.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "miurahr";
> +    repo = "py7zr";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

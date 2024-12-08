From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Sun, 08 Dec 2024 13:28:07 +0000
Message-ID: <358647.rc1874818547@nixpkgs.nixlore.dev>
In-Reply-To: <358647.patch.080c074f53ce@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.patch.080c074f53ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1874818547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  inherit version;
> +  pyproject = false;
> +
> +  src = fetchFromGitLab {
> +    domain = "git.collinwebdesigns.de";
> +    owner = "oscar.krause";
> +    repo = "fastapi-dls";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
This has been recently introduced and is lighter.

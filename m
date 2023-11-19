From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Sun, 19 Nov 2023 16:55:32 +0000
Message-ID: <264716.rc1398456659@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1398456659
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "unimatrix";
> +  version = "unstable-2023-04-25";
> +  format = "other";

```suggestion
  pyproject = false;
```

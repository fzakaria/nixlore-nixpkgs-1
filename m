From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Mon, 03 Jun 2024 18:58:35 +0000
Message-ID: <300749.rc1624913433@nixpkgs.nixlore.dev>
In-Reply-To: <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1624913433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2024.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jim-easterbrook";
> +    repo = "Photini";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-CYuMMySCQ2d0aVqfXHcRjXnH5H59bPtueCKqjso7QmU=";

```suggestion
    hash = "sha256-CYuMMySCQ2d0aVqfXHcRjXnH5H59bPtueCKqjso7QmU=";
```

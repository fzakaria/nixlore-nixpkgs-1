From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sat, 19 Apr 2025 19:32:28 +0000
Message-ID: <306767.rc2051564899@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2051564899
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  pname = "perfect_dark";
> +  version = "0-unstable-2025-01-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "fgsfdsfgs";
> +    repo = "perfect_dark";
> +    rev = "4f7817a0ca83a893ee515854ff4f93415810810a";
> +    hash = "sha256-J5dNkA8xXk5HgKpF+PMGSbH6Hj4M6dKp599C0PnaLT0=";

```suggestion
    rev = "0ac5fdd5c3ffc13b453e52dceef6beb219606cc3";
    hash = "sha256-+d4N6A00nVViQlzjOq5Ey6aUOQHEhWJhOY8FmIuTkHo=";
```

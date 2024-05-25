From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letterpress: init at 2.1
Date: Sat, 25 May 2024 06:55:55 +0000
Message-ID: <313689.rc1614397271@nixpkgs.nixlore.dev>
In-Reply-To: <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
References: <313689@nixpkgs.nixlore.dev> <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313689#discussion_r1614397271
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "letterpress";
> +  version = "2.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
> +    repo = pname;

```suggestion
    repo = "letterpress";
```

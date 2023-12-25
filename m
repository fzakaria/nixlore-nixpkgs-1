From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-releaser: init at 0.1.1
Date: Mon, 25 Dec 2023 21:03:18 +0000
Message-ID: <276698.rc1436153412@nixpkgs.nixlore.dev>
In-Reply-To: <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
References: <276698@nixpkgs.nixlore.dev> <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276698#discussion_r1436153412
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-releaser/package.nix b/pkgs/by-name/gi/git-releaser/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "git-releaser";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "git-releaser";
> +    repo = "git-releaser/";

Mistake? (:

```suggestion
    repo = "git-releaser";
```

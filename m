From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-git-committers-plugin-2: init at 2.4.1
Date: Mon, 07 Oct 2024 13:13:12 +0000
Message-ID: <344615.rc1790202841@nixpkgs.nixlore.dev>
In-Reply-To: <344615.patch.c61fc34b47d7@nixpkgs.nixlore.dev>
References: <344615@nixpkgs.nixlore.dev> <344615.patch.c61fc34b47d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344615#discussion_r1790202841
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix b/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ojacques";
> +    repo = "mkdocs-git-committers-plugin-2";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-hKt0K5gOkdUDwTlyMTwodl4gD1RD+s+CM+zEpngSnlc=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

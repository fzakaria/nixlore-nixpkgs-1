From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 12 Jul 2024 06:08:58 +0000
Message-ID: <325971.rc1675364540@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1675364540
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "posting";
> +    rev = version;
> +    hash = "sha256-1XLIAa1EQVYuphbMMtJHFdjjQ0s0DGr8fiom1zKCJGM=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
Please use `build-system` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

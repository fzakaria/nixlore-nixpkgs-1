From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: clean + python3Packages.doxmlparser: init at 1.12.0
Date: Tue, 24 Sep 2024 01:41:10 +0000
Message-ID: <334150.rc1772444759@nixpkgs.nixlore.dev>
In-Reply-To: <334150.patch.8955bab27aff@nixpkgs.nixlore.dev>
References: <334150@nixpkgs.nixlore.dev> <334150.patch.8955bab27aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334150#discussion_r1772444759
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/doxmlparser.nix b/pkgs/development/tools/documentation/doxygen/doxmlparser.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit (doxygen) version src;
> +  pname = "doxmlparser";
> +
> +  sourceRoot = "${src.name}/addon/doxmlparser";
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Fri, 06 Dec 2024 06:05:13 +0000
Message-ID: <358490.rc1872651884@nixpkgs.nixlore.dev>
In-Reply-To: <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1872651884
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-RwcPJmLGatDlBtCHEjIvFoeLuPmMByUl/UpH98MLVfw=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```

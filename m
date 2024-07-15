From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create ansible gendoc
Date: Mon, 15 Jul 2024 14:52:01 +0000
Message-ID: <327352.rc1677962744@nixpkgs.nixlore.dev>
In-Reply-To: <327352.patch.05ef34299c37@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev> <327352.patch.05ef34299c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352#discussion_r1677962744
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "giturlparse";
> +  version = "0.12.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "wP/3whrMQ1SRsXeVZuA4dXogXB/9y0fk+B6lKtjDhZo=";

```suggestion
    hash = "sha256-wP/3whrMQ1SRsXeVZuA4dXogXB/9y0fk+B6lKtjDhZo=";
```

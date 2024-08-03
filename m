From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Sat, 03 Aug 2024 15:00:35 +0000
Message-ID: <322590.rc1702802843@nixpkgs.nixlore.dev>
In-Reply-To: <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r1702802843
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyfdt";
> +  version = "0.3";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "pyfdt";
> +    sha256 = "sha256:1w7lp421pssfgv901103521qigwb12i6sk68lqjllfgz0lh1qq31";

- #325892

```suggestion
    hash = "sha256:1w7lp421pssfgv901103521qigwb12i6sk68lqjllfgz0lh1qq31";
```

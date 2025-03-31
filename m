From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wgpu-py: init at 0.21.1
Date: Mon, 31 Mar 2025 05:30:55 +0000
Message-ID: <383803.rc2020429525@nixpkgs.nixlore.dev>
In-Reply-To: <383803.patch.23f68b122a53@nixpkgs.nixlore.dev>
References: <383803@nixpkgs.nixlore.dev> <383803.patch.23f68b122a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383803#discussion_r2020429525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "wgpu-py";
> +  version = "0.21.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pygfx";
> +    repo = pname;

```suggestion
    repo = "wdpu-py";
```
Avoid re-using `pname` here.

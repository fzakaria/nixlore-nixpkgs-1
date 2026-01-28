From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:42:17 +0000
Message-ID: <408455.rc2737532900@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.af63b0c66222@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.af63b0c66222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737532900
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pidng/default.nix b/pkgs/development/python-modules/pidng/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  format = "setuptools";
> +
> +  propagatedBuildInputs = [ numpy ];
> +
> +  pythonImportsCheck = [ "pidng" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
similar here.

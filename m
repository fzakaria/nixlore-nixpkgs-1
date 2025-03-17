From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Isobiscuit package
Date: Mon, 17 Mar 2025 18:40:02 +0000
Message-ID: <390678.rc1999403569@nixpkgs.nixlore.dev>
In-Reply-To: <390678.patch.a2274f541283@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev> <390678.patch.a2274f541283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678#discussion_r1999403569
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
> +  };
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```

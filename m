From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Tue, 15 Oct 2024 09:15:52 +0000
Message-ID: <348012.rc1800769531@nixpkgs.nixlore.dev>
In-Reply-To: <348012.patch.4e560e16e71e@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev> <348012.patch.4e560e16e71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#discussion_r1800769531
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Wz9SwCqGcwphFJfm/7rMqj34b8JkcMI+P7QNwrx5Prs=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```

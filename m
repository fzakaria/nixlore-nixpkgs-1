From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wolframclient: init at 1.4.0
Date: Sun, 27 Apr 2025 09:28:26 +0000
Message-ID: <395540.rc2062575418@nixpkgs.nixlore.dev>
In-Reply-To: <395540.patch.74267626a6a8@nixpkgs.nixlore.dev>
References: <395540@nixpkgs.nixlore.dev> <395540.patch.74267626a6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395540#discussion_r2062575418
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-WfHwpxJX+nnERMyUiQl/504seJAVfyUqlhzqQG4X6fs=";
> +  };
> +
> +  propagatedBuildInputs = [

Isn't the package missing some dependencies?
> https://github.com/WolframResearch/WolframClientForPython/blob/1d77447e08ff1e829270bf1933b28335a0d25e02/setup.py#L62

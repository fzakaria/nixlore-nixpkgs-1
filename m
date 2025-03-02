From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:58:19 +0000
Message-ID: <386440.rc1976693102@nixpkgs.nixlore.dev>
In-Reply-To: <386440.patch.190100c498cb@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev> <386440.patch.190100c498cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976693102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siphash24/default.nix b/pkgs/development/python-modules/siphash24/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "sha256-/7XrRD4e7jLTUY/8mBbJ4dSo5P6pj8GRpSreIOZpKp0=";
> +  };
> +
> +  build-system = [
> +    meson
> +    meson-python
> +    cython
> +    pkg-config

`pkg-config` should be in `nativeBuildInputs`.

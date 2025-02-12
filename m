From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxw: init at 0.1.2
Date: Wed, 12 Feb 2025 16:05:38 +0000
Message-ID: <381313.rc1952951904@nixpkgs.nixlore.dev>
In-Reply-To: <381313.patch.f34f403bf5c2@nixpkgs.nixlore.dev>
References: <381313@nixpkgs.nixlore.dev> <381313.patch.f34f403bf5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381313#discussion_r1952951904
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mx/mxw/package.nix b/pkgs/by-name/mx/mxw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-iac7MpZASdmgh4bEobBLA6iMb2GhW6SqOzHMpVD8eWw=";
> +  };
> +
> +  nativeBuildInputs = [pkg-config];
> +
> +  buildInputs = [cargo systemd];

```suggestion
  buildInputs = [ systemd ];
```

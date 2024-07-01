From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Mon, 01 Jul 2024 21:36:06 +0000
Message-ID: <288931.rc1661565113@nixpkgs.nixlore.dev>
In-Reply-To: <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1661565113
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "chipsenkbeil";
> +    repo = "choose";
> +    rev = version;
> +    hash = "sha256-oR0GgMinKcBHaZWdE7O+mdbiLKKjkweECKbi80bjW+c=";
> +  };
> +
> +  buildInputs = [
> +    coreutils

```suggestion
```

`coreutils` should be part of stdenv.

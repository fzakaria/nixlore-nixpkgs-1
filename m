From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanglet: init at 1.6.5
Date: Tue, 15 Oct 2024 21:51:04 +0000
Message-ID: <336681.rc1802059045@nixpkgs.nixlore.dev>
In-Reply-To: <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
References: <336681@nixpkgs.nixlore.dev> <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336681#discussion_r1802059045
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangle/package.nix b/pkgs/by-name/ta/tangle/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "1.6.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "gottcode";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-xhFxH6yBKZwI5+5BX5F4H325h2V7hOLe7UocUMcrQAo=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "gottcode";
    repo = "tanglet";
    rev = "v${finalAttrs.version}";
    hash = "sha256-xhFxH6yBKZwI5+5BX5F4H325h2V7hOLe7UocUMcrQAo=";
  };
```

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itools: init at 1.1
Date: Thu, 30 May 2024 06:49:59 +0000
Message-ID: <315797.rc1620062807@nixpkgs.nixlore.dev>
In-Reply-To: <315797.patch.57814866676a@nixpkgs.nixlore.dev>
References: <315797@nixpkgs.nixlore.dev> <315797.patch.57814866676a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315797#discussion_r1620062807
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itools/package.nix b/pkgs/by-name/it/itools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ libitl perl ];
> +
> +  outputs = [ "out" "man" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "arabeyes-org";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "itools";
    rev = finalAttrs.version;
```

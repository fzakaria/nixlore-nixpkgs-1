From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m8c: init at 1.7.8
Date: Wed, 04 Dec 2024 06:33:36 +0000
Message-ID: <361671.rc1868791794@nixpkgs.nixlore.dev>
In-Reply-To: <361671.patch.bb2a1fd9b091@nixpkgs.nixlore.dev>
References: <361671@nixpkgs.nixlore.dev> <361671.patch.bb2a1fd9b091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361671#discussion_r1868791794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m8/m8c/package.nix b/pkgs/by-name/m8/m8c/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-kUXNtAO8yUBeBg1NEwk+3jB7lL8ITm5hmXiemTUWbGc=";
> +  };
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  nativeBuildInputs = [
> +    gnumake

```suggestion
```

`stdenv` has `make` by default

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Thu, 17 Apr 2025 07:28:52 +0000
Message-ID: <398406.rc2048400062@nixpkgs.nixlore.dev>
In-Reply-To: <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2048400062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "blopker";
> +    repo = "codebook";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DDh9yQn5KqsKTi0YP4ulxVMmZv74CgaLA7QF67TnfYY=";
> +  };
> +
> +  buildAndTestSubdir = "crates/codebook-lsp";
> +  useFetchCargoVendor = true;

```suggestion
```

(update your nixpkgs checkout)

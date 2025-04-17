From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdvdfs-cli: init at 0.8.3
Date: Thu, 17 Apr 2025 01:50:34 +0000
Message-ID: <399354.rc2048062197@nixpkgs.nixlore.dev>
In-Reply-To: <399354.patch.c26e77f5e5d8@nixpkgs.nixlore.dev>
References: <399354@nixpkgs.nixlore.dev> <399354.patch.c26e77f5e5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399354#discussion_r2048062197
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdvdfs-cli/package.nix b/pkgs/by-name/xd/xdvdfs-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "antangelo";
> +    repo = "xdvdfs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-58f9eznPKeUVnUvslcm0CQPC+1xU3Zto+R56IXPBKT4=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```

No longer needed, it's by default now. Please also update your nixpkgs checkout

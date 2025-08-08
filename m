From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: init at 0-unstable-2025-08-29
Date: Fri, 08 Aug 2025 22:36:51 +0000
Message-ID: <418857.rc2264087294@nixpkgs.nixlore.dev>
In-Reply-To: <418857.patch.b66c11dc88aa@nixpkgs.nixlore.dev>
References: <418857@nixpkgs.nixlore.dev> <418857.patch.b66c11dc88aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418857#discussion_r2264087294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "cosmic-reader";
> +    rev = "9ea7c8513a06a7f5968db7eaa6273dd3dc411072";
> +    hash = "sha256-NmpgC0e4igDNV7RtqabR9EE3QNsMksU+Q7m9R0zD1Ic=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```

this no need

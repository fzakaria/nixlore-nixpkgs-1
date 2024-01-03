From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayimg: 1.12 -> 2.0
Date: Wed, 03 Jan 2024 20:12:50 +0000
Message-ID: <278552.rc1440896277@nixpkgs.nixlore.dev>
In-Reply-To: <278552.patch.1ea7532040b2@nixpkgs.nixlore.dev>
References: <278552@nixpkgs.nixlore.dev> <278552.patch.1ea7532040b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278552#discussion_r1440896277
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
> @@ -19,19 +19,20 @@
> [...]
> +  version = "2.0";
>  
>    src = fetchFromGitHub {
>      owner = "artemsen";
>      repo = "swayimg";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-aKDt4lPh4w0AOucN7VrA7mo8SHI9eJqdrpJF+hG93gI=";
> +    sha256 = "sha256-JL48l7hwx+apQY7GJ6soaPXoOmxXk6iqrUxRy9hT5YI=";

```suggestion
    hash = "sha256-JL48l7hwx+apQY7GJ6soaPXoOmxXk6iqrUxRy9hT5YI=";
```

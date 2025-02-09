From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renpy: 8.3.1.24090601 -> 8.3.4.24120703; modernize derivation
Date: Sun, 09 Feb 2025 13:28:48 +0000
Message-ID: <378312.rc1948106357@nixpkgs.nixlore.dev>
In-Reply-To: <378312.patch.e100269019ac@nixpkgs.nixlore.dev>
References: <378312@nixpkgs.nixlore.dev> <378312.patch.e100269019ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378312#discussion_r1948106357
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -1,89 +1,84 @@
> [...]
> +  version = "8.3.4.24120703";
>  
>    src = fetchFromGitHub {
>      owner = "renpy";
>      repo = "renpy";
> -    rev = version;
> -    hash = "sha256-k8mcDzaFngRF3Xl9cinUFU0T9sjxNIVrECUguARJVZ4=";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```

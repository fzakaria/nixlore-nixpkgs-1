From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitrise: 2.29.1 -> 2.30.4
Date: Sat, 15 Mar 2025 21:12:47 +0000
Message-ID: <389320.rc1997329785@nixpkgs.nixlore.dev>
In-Reply-To: <389320.patch.3a3fc27987f3@nixpkgs.nixlore.dev>
References: <389320@nixpkgs.nixlore.dev> <389320.patch.3a3fc27987f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389320#discussion_r1997329785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "2.30.4";
>  
>    src = fetchFromGitHub {
>      owner = "bitrise-io";
>      repo = "bitrise";
> -    rev = version;
> -    hash = "sha256-pBaXOGFDmweyJaF+Wp4qAil8yAtUYO6UoKTLAPrq7F8=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

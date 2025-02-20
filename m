From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {kmscon,libtsm}: bump revision to latest
Date: Thu, 20 Feb 2025 13:19:26 +0000
Message-ID: <383631.rc1963552512@nixpkgs.nixlore.dev>
In-Reply-To: <383631.patch.5cf107a7219a@nixpkgs.nixlore.dev>
References: <383631@nixpkgs.nixlore.dev> <383631.patch.5cf107a7219a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383631#discussion_r1963552512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "69922bde02c7af83b4d48a414cc6036af7388626";
>  
>    src = fetchFromGitHub {
>      owner = "Aetf";
>      repo = "libtsm";
> -    rev = "v${version}";
> -    sha256 = "sha256-BYMRPjGRVSnYzkdbxypkuE0YkeVLPJ32iGZ1b0R6wto=";
> +    rev = "${version}";

```suggestion
    rev = "69922bde02c7af83b4d48a414cc6036af7388626";
```

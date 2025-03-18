From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-gmmlib: 22.6.0 -> 22.7.0
Date: Tue, 18 Mar 2025 23:34:05 +0000
Message-ID: <388579.rc2002160788@nixpkgs.nixlore.dev>
In-Reply-To: <388579.patch.e9ec6706346b@nixpkgs.nixlore.dev>
References: <388579@nixpkgs.nixlore.dev> <388579.patch.e9ec6706346b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388579#discussion_r2002160788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-gmmlib/package.nix b/pkgs/by-name/in/intel-gmmlib/package.nix
> @@ -10,13 +10,13 @@
> [...]
>    pname = "intel-gmmlib";
> -  version = "22.6.0";
> +  version = "22.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "gmmlib";
>      rev = "intel-gmmlib-${version}";

```suggestion
    tag = "intel-gmmlib-${version}";
```

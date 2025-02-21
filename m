From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: 1.2.2 -> 1.2.3
Date: Fri, 21 Feb 2025 05:03:39 +0000
Message-ID: <383828.rc1964851303@nixpkgs.nixlore.dev>
In-Reply-To: <383828.patch.dd332aeb137b@nixpkgs.nixlore.dev>
References: <383828@nixpkgs.nixlore.dev> <383828.patch.dd332aeb137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383828#discussion_r1964851303
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "reproxy";
> -  version = "1.2.2";
> +  version = "1.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "umputun";
>      repo = "reproxy";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.11.3 -> 1.12.0, fix external plugin issue
Date: Sun, 02 Feb 2025 19:37:38 +0000
Message-ID: <359426.rc1938562084@nixpkgs.nixlore.dev>
In-Reply-To: <359426.patch.e170ee7cfccd@nixpkgs.nixlore.dev>
References: <359426@nixpkgs.nixlore.dev> <359426.patch.e170ee7cfccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359426#discussion_r1938562084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -15,13 +15,13 @@ let
> [...]
>    pname = "coredns";
> -  version = "1.11.3";
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "coredns";
>      repo = "coredns";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

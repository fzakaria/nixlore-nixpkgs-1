From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] polaris: 0.14.3 -> 0.15.0
Date: Wed, 12 Mar 2025 17:11:54 +0000
Message-ID: <379645.rc1991946517@nixpkgs.nixlore.dev>
In-Reply-To: <379645.patch.375c8aa69ed5@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev> <379645.patch.375c8aa69ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645#discussion_r1991946517
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "0.15.0";
>  
>    src = fetchFromGitHub {
>      owner = "agersant";
>      repo = "polaris";
> -    rev = version;
> -    hash = "sha256-2GHYIlEzRS7KXahdrxMjyIcPCNw8gXJw5/4ZpB/zT3Y=";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```

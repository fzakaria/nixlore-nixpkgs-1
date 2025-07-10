From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yq-go: clean up & 4.45.4 -> 4.46.1
Date: Thu, 10 Jul 2025 07:53:50 +0000
Message-ID: <423943.rc2196900525@nixpkgs.nixlore.dev>
In-Reply-To: <423943.patch.a3932b626d4c@nixpkgs.nixlore.dev>
References: <423943@nixpkgs.nixlore.dev> <423943.patch.a3932b626d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423943#discussion_r2196900525
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
> @@ -5,21 +5,21 @@
> [...]
>    pname = "yq-go";
> -  version = "4.45.4";
> +  version = "4.46.1";
>  
>    src = fetchFromGitHub {
>      owner = "mikefarah";
>      repo = "yq";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

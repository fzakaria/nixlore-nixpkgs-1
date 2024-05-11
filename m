From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: 1.0.0-alpha.0 -> 1.1.0
Date: Sat, 11 May 2024 15:50:30 +0000
Message-ID: <296846.rc1597468848@nixpkgs.nixlore.dev>
In-Reply-To: <296846.patch.7321c7cb6f86@nixpkgs.nixlore.dev>
References: <296846@nixpkgs.nixlore.dev> <296846.patch.7321c7cb6f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296846#discussion_r1597468848
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -1,38 +1,53 @@
> [...]
>    pname = "onagre";
> -  version = "1.0.0-alpha.0";
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
> -    owner = "oknozor";
> +    owner = "onagre-launcher";
>      repo = pname;

```suggestion
    repo = "onagre";
```

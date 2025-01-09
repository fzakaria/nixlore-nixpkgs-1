From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.8.8 -> 1.9.0
Date: Thu, 09 Jan 2025 17:02:24 +0000
Message-ID: <372424.rc1909170974@nixpkgs.nixlore.dev>
In-Reply-To: <372424.patch.ee1d8d4d66c4@nixpkgs.nixlore.dev>
References: <372424@nixpkgs.nixlore.dev> <372424.patch.ee1d8d4d66c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372424#discussion_r1909170974
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -15,16 +15,16 @@
> [...]
>      pname = "opentofu";
> -    version = "1.8.8";
> +    version = "1.9.0";
>  
>      src = fetchFromGitHub {
>        owner = "opentofu";
>        repo = "opentofu";
>        rev = "v${version}";

```suggestion
      tag = "v${version}";
```

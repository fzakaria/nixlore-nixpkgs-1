From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: 2.0.0-beta.40 -> 2.0.0-beta.43
Date: Sat, 28 Sep 2024 11:01:52 +0000
Message-ID: <341333.rc1779464726@nixpkgs.nixlore.dev>
In-Reply-To: <341333.patch.b1aac690ed0d@nixpkgs.nixlore.dev>
References: <341333@nixpkgs.nixlore.dev> <341333.patch.b1aac690ed0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341333#discussion_r1779464726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
> @@ -8,21 +8,22 @@
> [...]
>  
>    disabled = python3Packages.pythonOlder "3.9";
> +  pythonRelaxDeps = true;
>  
>    src = fetchFromGitHub {
>      owner = "yutto-dev";
>      repo = "yutto";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

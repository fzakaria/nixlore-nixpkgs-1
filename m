From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno: 1.11.4 -> 1.12.0
Date: Fri, 26 Apr 2024 14:19:18 +0000
Message-ID: <306977.rc1581106803@nixpkgs.nixlore.dev>
In-Reply-To: <306977.patch.cacdbb152a8e@nixpkgs.nixlore.dev>
References: <306977@nixpkgs.nixlore.dev> <306977.patch.cacdbb152a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306977#discussion_r1581106803
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kyverno/default.nix b/pkgs/applications/networking/cluster/kyverno/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "kyverno";
>      repo = "kyverno";
>      rev = "v${version}";
> -    sha256 = "sha256-6Qrd7/h9G8KvzUxPNXUV/RnWImFrxm1FILeik8bWLnA=";
> +    sha256 = "sha256-hFRqhw1iV9S13NQ7Y9SPeHHWZ/ls9fiiqlP3vuPeRlY=";

```suggestion
    hash = "sha256-hFRqhw1iV9S13NQ7Y9SPeHHWZ/ls9fiiqlP3vuPeRlY=";
```

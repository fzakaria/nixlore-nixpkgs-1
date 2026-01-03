From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 03:24:11 +0000
Message-ID: <391574.rc2658682721@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658682721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
> @@ -4,32 +4,40 @@
> [...]
> +    rev = "10a34a5b7b5fe2d7c1398134400812d69d9c2432";
> +    hash = "sha256-PcY10Zh6NelZtwBhzRdvVq9sW7LdWsfP0Ta8OW4Wls8=";
> +
> +    # tag = "v${finalAttrs.version}";
>    };
>  
> +  ## I'd use stable but someone might appreciate that we include commits like b0df3c6
> +

```suggestion
```

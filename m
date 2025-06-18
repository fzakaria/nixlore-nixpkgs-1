From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Wed, 18 Jun 2025 10:55:50 +0000
Message-ID: <417048.rc2154302894@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2154302894
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix b/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix
> @@ -0,0 +1,41 @@
> [...]
> +  name,
> +  url,
> +  hash,
> +  npmDepsHash,
> +  patches ? [ ],
> +}:
> +
> +{

suggestion: I'm not sure but it seems to me like there's no need to split in 2 functions here, right?

```suggestion
```

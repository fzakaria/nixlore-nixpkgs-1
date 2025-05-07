From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sudo-rs: 0.2.5 -> 0.2.6
Date: Wed, 07 May 2025 19:16:35 +0000
Message-ID: <405013.rc2078328175@nixpkgs.nixlore.dev>
In-Reply-To: <405013.patch.7bc3861c8810@nixpkgs.nixlore.dev>
References: <405013@nixpkgs.nixlore.dev> <405013.patch.7bc3861c8810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405013#discussion_r2078328175
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -8,20 +8,21 @@
> [...]
> +  version = "0.2.6";
>  
>    src = fetchFromGitHub {
>      owner = "trifectatechfoundation";
>      repo = "sudo-rs";
> -    rev = "v${version}";
> -    hash = "sha256-apvMcn/1dV9uujyoHikiOxregwWtAFPvrZvYjd3XQwM=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

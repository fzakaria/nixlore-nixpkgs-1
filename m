From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo-cli: add shell completions
Date: Mon, 12 May 2025 00:09:34 +0000
Message-ID: <406291.rc2083659738@nixpkgs.nixlore.dev>
In-Reply-To: <406291.patch.7e5847d45799@nixpkgs.nixlore.dev>
References: <406291@nixpkgs.nixlore.dev> <406291.patch.7e5847d45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406291#discussion_r2083659738
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -1,32 +1,37 @@
> [...]
> +  version = "0.3.0";
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "Cyborus";
>      repo = "forgejo-cli";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
while we're at

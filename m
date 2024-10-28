From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Mon, 28 Oct 2024 09:41:25 +0000
Message-ID: <349765.rc1818722198@nixpkgs.nixlore.dev>
In-Reply-To: <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev> <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#discussion_r1818722198
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/c-intro-and-ref/c-intro-and-ref-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-1fo5/RQz4sTA6lY4wBYuvubsAP/tYoYhI3sQAlFx60o=";
> +  };
> +
> +  meta = {
> +    description = "Explains the C language for use with the GNU Compiler Collection (GCC) on the GNU/Linux system and other systems";

```suggestion
    description = "GNU C Language Introduction and Reference Manual";
```

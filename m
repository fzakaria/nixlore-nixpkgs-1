From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sat, 19 Apr 2025 21:26:41 +0000
Message-ID: <400164.rc2051583201@nixpkgs.nixlore.dev>
In-Reply-To: <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051583201
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -705,15 +705,15 @@ Some projects, especially GNOME applications, are built with the Meson Build Sys
> [...]
>    version = "0.95.0";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      owner = "World";
>      repo = "health";
> -    rev = version;
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```

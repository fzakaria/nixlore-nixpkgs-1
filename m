From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sat, 19 Apr 2025 21:26:52 +0000
Message-ID: <400164.rc2051583226@nixpkgs.nixlore.dev>
In-Reply-To: <400164.patch.b4515ff6c245@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.patch.b4515ff6c245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051583226
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -82,15 +82,15 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nixos";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +    repo = "myproject";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```

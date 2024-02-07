From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Wed, 07 Feb 2024 13:27:46 +0000
Message-ID: <286993.rc1481475069@nixpkgs.nixlore.dev>
In-Reply-To: <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev> <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#discussion_r1481475069
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
> @@ -6,21 +6,21 @@
> [...]
> +  version = "0.15.4";
>  
>    src = fetchFromSourcehut {
>      owner = "~sircmpwn";
>      repo = "pages.sr.ht";
>      rev = version;
> -    sha256 = "sha256-vUN6c6cyhcLI8bKrFYKoxlBQ29VS/bowpSfBRmi47wg=";
> +    sha256 = "sha256-3kdQVIL7xaIPu2elxj1k+4/y75bd+OKP5+VPSniF7w8=";

```suggestion
    hash = "sha256-3kdQVIL7xaIPu2elxj1k+4/y75bd+OKP5+VPSniF7w8=";
```

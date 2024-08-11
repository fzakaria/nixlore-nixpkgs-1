From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ijq: 1.1.0 -> 1.1.1
Date: Sun, 11 Aug 2024 06:15:20 +0000
Message-ID: <333783.rc1712916115@nixpkgs.nixlore.dev>
In-Reply-To: <333783.patch.8fa374304f55@nixpkgs.nixlore.dev>
References: <333783@nixpkgs.nixlore.dev> <333783.patch.8fa374304f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333783#discussion_r1712916115
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
> @@ -1,21 +1,37 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromSourcehut {
>      owner = "~gpanders";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-KtWJwIofMKW+03DFY4UWf3ni1DKuH289svh8iOPo1so=";
> +    sha256 = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";

```suggestion
    hash = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzfse: modernize derivation
Date: Thu, 31 Oct 2024 12:45:46 +0000
Message-ID: <348766.rc1824394817@nixpkgs.nixlore.dev>
In-Reply-To: <348766.patch.6540042e2767@nixpkgs.nixlore.dev>
References: <348766@nixpkgs.nixlore.dev> <348766.patch.6540042e2767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348766#discussion_r1824394817
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzfse/package.nix b/pkgs/by-name/lz/lzfse/package.nix
> @@ -1,29 +1,33 @@
> [...]
>    version = "1.0";
>  
>    src = fetchFromGitHub {
>      owner = "lzfse";
>      repo = "lzfse";
> -    rev = "lzfse-${version}";
> -    sha256 = "1mfh6y6vpvxsdwmqmfbkqkwvxc0pz2dqqc72c6fk9sbsrxxaghd5";
> +    rev = "88e2d2788b4021d0b2eb9fe2d97352ae9190f128";

```suggestion
    rev = "lzfse-${finalAttrs.version}";
```

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket,racket-minimal: 8.11 -> 8.11.1
Date: Thu, 30 Nov 2023 07:54:39 +0000
Message-ID: <271131.rc1410277737@nixpkgs.nixlore.dev>
In-Reply-To: <271131.patch.cda93e08b20f@nixpkgs.nixlore.dev>
References: <271131@nixpkgs.nixlore.dev> <271131.patch.cda93e08b20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271131#discussion_r1410277737
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -6,7 +6,7 @@ racket.overrideAttrs (oldAttrs: rec {
>    version = oldAttrs.version;
>    src = oldAttrs.src.override {
>      name = "${pname}-${version}";
> -    sha256 = "sha256-IsWWpZi5JXZV2AlLTjFtFj7nu15jWw4Htzgs2Wew54U=";
> +    sha256 = "sha256-H1X9bhQw9yOaESbK4+tveFWVb4EyMNGLKukwKAo588w=";

```suggestion
    hash = "sha256-H1X9bhQw9yOaESbK4+tveFWVb4EyMNGLKukwKAo588w=";
```

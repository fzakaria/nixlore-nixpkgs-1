From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: Adding OpenEXR Support
Date: Thu, 20 Jun 2024 11:09:36 +0000
Message-ID: <287566.rc1647404057@nixpkgs.nixlore.dev>
In-Reply-To: <287566.patch.286a1ee6d83e@nixpkgs.nixlore.dev>
References: <287566@nixpkgs.nixlore.dev> <287566.patch.286a1ee6d83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287566#discussion_r1647404057
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -150,6 +151,7 @@ stdenv.mkDerivation rec {
>      freetype
>      opencolorio_1
>      djv-deps
> +    openexr.dev

```suggestion
    openexr
```

(This is completely equivalent.)

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.turnt: 1.11.0 -> 1.12.0
Date: Sat, 13 Jul 2024 15:13:06 +0000
Message-ID: <326708.rc1676841700@nixpkgs.nixlore.dev>
In-Reply-To: <326708.patch.6f8bb8733cf6@nixpkgs.nixlore.dev>
References: <326708@nixpkgs.nixlore.dev> <326708.patch.6f8bb8733cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326708#discussion_r1676841700
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/turnt/default.nix b/pkgs/development/python-modules/turnt/default.nix
> @@ -9,12 +9,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-XN+qzRgZMSdeBmW0OM36mQ79sRCuP8E++SqH8FOoEq0=";
> +    hash = "sha256-4K7cqGwKErGbZ+dxVa06v8aIfrpVLC293d29QT+vsBw=";
>    };
>  
>    nativeBuildInputs = [ flit ];

```suggestion
  nativeBuildInputs = [ flit-core ];
```

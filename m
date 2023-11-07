From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.10.0 -> 2.10.1; fix #265883
Date: Tue, 07 Nov 2023 12:17:31 +0000
Message-ID: <266016.rc1384826273@nixpkgs.nixlore.dev>
In-Reply-To: <266016.patch.5b6fd0247adb@nixpkgs.nixlore.dev>
References: <266016@nixpkgs.nixlore.dev> <266016.patch.5b6fd0247adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266016#discussion_r1384826273
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -98,13 +108,23 @@ buildPythonApplication rec {
> [...]
> +        install -Dm644 pyproject.toml -t $out
> +      '';
> +    };
> +  };
>  
>    meta = with lib; {
> -    homepage = "https://pdm.fming.dev";
> +    homepage = "https://pdm-project.dev";

```suggestion
    homepage = "https://pdm-project.org";
```

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavalcade: init at 0.8
Date: Sun, 18 Aug 2024 15:50:38 +0000
Message-ID: <330067.rc1721007219@nixpkgs.nixlore.dev>
In-Reply-To: <330067.patch.f1e0916d3008@nixpkgs.nixlore.dev>
References: <330067@nixpkgs.nixlore.dev> <330067.patch.f1e0916d3008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330067#discussion_r1721007219
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  dependencies = with python3Packages; [
> +    pygobject3
> +    gst-python
> +    pillow
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook3

```suggestion
    wrapGAppsHook3
    copyDesktopItems
```

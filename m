From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.ffmpeg: 1.2.1 -> 1.2.5
Date: Thu, 05 Jun 2025 04:19:10 +0000
Message-ID: <413753.rc2127904625@nixpkgs.nixlore.dev>
In-Reply-To: <413753.patch.38197073c4af@nixpkgs.nixlore.dev>
References: <413753@nixpkgs.nixlore.dev> <413753.patch.38197073c4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413753#discussion_r2127904625
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
> @@ -1,19 +1,23 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/savonet/ocaml-ffmpeg";
>      description = "Bindings for the ffmpeg libraries";
> -    license = licenses.lgpl21Only;
> -    maintainers = with maintainers; [ dandellion ];
> +    changelog = "https://github.com/savonet/ocaml-ffmpeg/releases/tag/${src.tag}";

```suggestion
    changelog = "https://raw.githubusercontent.com/savonet/ocaml-ffmpeg/refs/tags/${src.tag}/CHANGES";
```

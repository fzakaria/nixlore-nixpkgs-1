From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.ffmpeg: 1.2.1 -> 1.2.5
Date: Fri, 06 Jun 2025 14:23:49 +0000
Message-ID: <413753.rc2132298269@nixpkgs.nixlore.dev>
In-Reply-To: <413753.rc2127904625@nixpkgs.nixlore.dev>
References: <413753@nixpkgs.nixlore.dev> <413753.rc2127904625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413753#discussion_r2132298269
X-GitHub-Login: momeemt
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

Thanks for pointing it out! I have fixed it.

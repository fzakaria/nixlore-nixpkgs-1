From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ani-cli: 4.8 -> 4.9
Date: Thu, 19 Dec 2024 10:24:37 +0000
Message-ID: <366140.rc1891568489@nixpkgs.nixlore.dev>
In-Reply-To: <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
References: <366140@nixpkgs.nixlore.dev> <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366140#discussion_r1891568489
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -64,7 +54,7 @@ stdenvNoCC.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/pystardust/ani-cli";
> -    description = "A cli tool to browse and play anime";
> +    description = "Cli tool to browse and play anime";

```suggestion
    description = "CLI tool to browse and play anime";
```

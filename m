From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/LANraragi: Add `openFirewall` option
Date: Mon, 07 Jul 2025 07:15:14 +0000
Message-ID: <421882.rc2189170717@nixpkgs.nixlore.dev>
In-Reply-To: <421882.patch.f7e134def959@nixpkgs.nixlore.dev>
References: <421882@nixpkgs.nixlore.dev> <421882.patch.f7e134def959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421882#discussion_r2189170717
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -22,6 +22,10 @@ in
>          description = "Port for LANraragi's web interface.";
>        };
>  
> +      openFirewall = lib.mkEnableOption // {

```suggestion
      openFirewall = lib.mkEnableOption "" // {
```
oops, found a mistake

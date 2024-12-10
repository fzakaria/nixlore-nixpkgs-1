From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 18:28:17 +0000
Message-ID: <357523.rc1878620690@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1878620690
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,84 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.services.hotResize;
> +in
> +{
> +  options.services.hotResize = {
> +    enable = lib.mkEnableOption "Enable hot resize service for filesystems";

```suggestion
    enable = lib.mkEnableOption "the hot resize service for filesystems";
```

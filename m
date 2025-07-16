From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Wed, 16 Jul 2025 19:13:25 +0000
Message-ID: <329496.rc2211337431@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2211337431
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,125 @@
> [...]
> +in
> +{
> +  options.services.displayManager.lemurs = {
> +    enable = lib.mkEnableOption "" // {
> +      description = ''
> +        Whether to enable lemurs, a customizable TUI display/login manager.
> +
> +        Note: For Wayland compositors, your user must be in the "seat" group.

```suggestion
        ::: {.note}
        For Wayland compositors, your user must be in the "seat" group.
        :::
```

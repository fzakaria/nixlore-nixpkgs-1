From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Fri, 12 Apr 2024 02:11:04 +0000
Message-ID: <303225.rc1561928254@nixpkgs.nixlore.dev>
In-Reply-To: <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev> <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#discussion_r1561928254
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
> @@ -0,0 +1,60 @@
> [...]
> +  options = {
> +
> +    xdg.terminal-exec = {
> +      enable = mkEnableOption "Whether to enable the [proposal](https://gitlab.freedesktop.org/xdg/xdg-specs/-/merge_requests/46) for XDG terminal execution utility.";
> +      package = mkPackageOption pkgs "xdg-terminal-exec" {
> +        extraDescription = "The implementation of the XDG terminal execution utility proposal.";
> +      };
> +      config = mkOption {

```suggestion
      settings = mkOption {
```

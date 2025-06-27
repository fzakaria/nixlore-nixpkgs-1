From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filebrowser-quantum: init module
Date: Fri, 27 Jun 2025 04:55:38 +0000
Message-ID: <420300.rc2170779589@nixpkgs.nixlore.dev>
In-Reply-To: <420300.patch.37ca59e16298@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev> <420300.patch.37ca59e16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300#discussion_r2170779589
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser-quantum.nix b/nixos/modules/services/web-apps/filebrowser-quantum.nix
> @@ -0,0 +1,363 @@
> [...]
> +
> +let
> +  cfg = config.services.filebrowser-quantum;
> +  jsonFormat = pkgs.formats.json { };
> +in
> +{
> +  options.services.filebrowser-quantum = with lib; {
> +    enable = mkEnableOption "Filebrowser-quantum web file manager";

```suggestion
    enable = lib.mkEnableOption "Filebrowser-quantum web file manager";
```
And so on

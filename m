From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: init at 20.6.1
Date: Sat, 27 Jan 2024 21:20:12 +0000
Message-ID: <284154.rc1468656938@nixpkgs.nixlore.dev>
In-Reply-To: <284154.patch.1d3e2a92bc51@nixpkgs.nixlore.dev>
References: <284154@nixpkgs.nixlore.dev> <284154.patch.1d3e2a92bc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284154#discussion_r1468656938
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/alvr.nix b/nixos/modules/programs/alvr.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  cfg = config.programs.alvr;
> +in
> +{
> +  options = {
> +    programs.alvr = {
> +      enable = mkEnableOption (lib.mdDoc "Whether to enable ALVR, the VR desktop streamer.");

```suggestion
      enable = mkEnableOption (lib.mdDoc "ALVR, the VR desktop streamer");
```
This is added by `mkEnableOption` already

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 16 Jul 2024 19:29:21 +0000
Message-ID: <327184.rc1679969103@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1679969103
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,57 @@
> [...]
> +  cfg = config.services.goatcounter;
> +  stateDir = "goatcounter";
> +in
> +
> +{
> +  options = {
> +    services.goatcounter = {
> +      enable = lib.mkEnableOption "Easy web analytics. No tracking of personal data.";

```suggestion
      enable = lib.mkEnableOption "goatcounter";
```
Otherwise you get _"Whether to enable Easy web analytics. No tracking of personal data…"_

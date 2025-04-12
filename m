From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gowitness: init module
Date: Sat, 12 Apr 2025 21:14:00 +0000
Message-ID: <398196.rc2040741808@nixpkgs.nixlore.dev>
In-Reply-To: <398196.patch.10b6062e4609@nixpkgs.nixlore.dev>
References: <398196@nixpkgs.nixlore.dev> <398196.patch.10b6062e4609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398196#discussion_r2040741808
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/gowitness.nix b/nixos/modules/services/security/gowitness.nix
> @@ -0,0 +1,142 @@
> [...]
> +}:
> +let
> +  cfg = config.services.gowitness;
> +in
> +{
> +
> +  options.services.gowitness = {
> +    enable = lib.mkEnableOption "Wether to enable gowitness.";

```suggestion
    enable = lib.mkEnableOption "gowitness";
```
"Whether to enable" already gets prepended, see https://github.com/NixOS/nixpkgs/blob/78863b295ae8f041bd1777af18de1d0e43840ec0/lib/options.nix#L180-L187

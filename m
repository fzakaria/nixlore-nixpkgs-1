From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:03:50 +0000
Message-ID: <336097.rc1725354999@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725354999
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix b/pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "MrFoxPro";
> +  name = "lapce-nix";
> +  version = "0.0.1";
> +  hash = "sha256-n+j8p6sB/Bxdp0iY6Gty9Zkpv9Rg34HjKsT1gUuGDzQ=";
> +  meta = {
> +    description = "Plugin for oxalica/nil: Nix Language server, an incremental analysis assistent for writing in Nix.";

```suggestion
    description = "Plugin for oxalica/nil: Nix Language server, an incremental analysis assistent for writing in Nix";
```

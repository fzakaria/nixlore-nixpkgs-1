From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:05:03 +0000
Message-ID: <336097.rc1725356544@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725356544
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix b/pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "DissolveDZ";
> +  name = "neonight";
> +  version = "0.1.0";
> +  hash = "sha256-QKnf0zXbbLG8yTkGNJXoYemY521Fjr/hMTYSVYQywP0=";
> +  meta = {
> +    description = "A modern dark theme made specifically for Lapce";

```suggestion
    description = "Modern dark theme made specifically for Lapce";
```

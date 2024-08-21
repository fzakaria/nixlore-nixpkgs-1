From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:01:29 +0000
Message-ID: <336097.rc1725351732@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725351732
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "ghishadow";
> +  name = "tokyo-night";
> +  version = "0.2.0";
> +  hash = "sha256-JTHsKph1tdHMH0jG9+hzJ+iEtXhQWH42H3CD8ih5e+A=";
> +  meta = {
> +    description = "A clean, dark Lapce theme that celebrates the lights of Downtown Tokyo at night.";

```suggestion
    description = "Clean, dark Lapce theme that celebrates the lights of Downtown Tokyo at night.";
```

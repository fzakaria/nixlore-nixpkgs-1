From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:01:41 +0000
Message-ID: <336097.rc1725351964@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725351964
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "ghishadow";
> +  name = "kanagawa";
> +  version = "0.0.6";
> +  hash = "sha256-LdNSPVF7tG4EbN50yU4yKENO6wPWkg9Y7qv7pcZoKSQ=";
> +  meta = {
> +    description = "dark colorscheme inspired by the colors of the famous painting by Katsushika Hokusai. (based on Neovim theme)";

```suggestion
    description = "Dark colorscheme inspired by the colors of the famous painting by Katsushika Hokusai. (based on Neovim theme)";
```

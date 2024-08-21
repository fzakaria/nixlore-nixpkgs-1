From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:02:33 +0000
Message-ID: <336097.rc1725353113@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725353113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix b/pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "c-sleuth";
> +  name = "pastel-collection-lapce";
> +  version = "0.1.0";
> +  hash = "sha256-wtODtc/oAxBB1wH5uQ4c/8g/Awa8kVDlvfxeRwcYUvs=";
> +  meta = {
> +    description = "A collection of pastel themes for Lapce";

```suggestion
    description = "Collection of pastel themes for Lapce";
```

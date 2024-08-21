From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:01:13 +0000
Message-ID: <336097.rc1725351447@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725351447
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix b/pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "nvarner";
> +  name = "typst-lsp";
> +  version = "0.13.0";
> +  hash = "sha256-ibo6fbq7+WvWVZGp1UB8bf+AeXTn70b5fCIkvTmfivQ=";
> +  meta = {
> +    description = "A language server for Typst";

```suggestion
    description = "Language server for Typst";
```

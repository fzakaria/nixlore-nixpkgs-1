From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 15:59:23 +0000
Message-ID: <336097.rc1725348938@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725348938
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix b/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "xiaoxin-sky";
> +  name = "lapce-rome";
> +  version = "0.0.1";
> +  hash = "sha256-fChbExavT24DVvtqQMmXdrlvqTUoaUb5WtQly82PSiY=";
> +  meta = {
> +    description = "a Faster(⚡)  formatter, linter, bundler, and more for JavaScript, TypeScript, JSON, HTML, Markdown, and CSS.";

```suggestion
    description = "Faster(⚡)  formatter, linter, bundler, and more for JavaScript, TypeScript, JSON, HTML, Markdown, and CSS";
```

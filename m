From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Mon, 12 Aug 2024 20:13:25 +0000
Message-ID: <302761.rc1714316438@nixpkgs.nixlore.dev>
In-Reply-To: <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev> <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#discussion_r1714316438
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakoune-lsp/Hardcode-perl.patch b/pkgs/by-name/ka/kakoune-lsp/Hardcode-perl.patch
> @@ -0,0 +1,51 @@
> [...]
> +         set-register '"' %arg{1}
> +         execute-keys <a-P>
> +@@ -2469,7 +2460,7 @@ define-command lsp-snippets-insert -hidden -params 1 %[
> + define-command -hidden lsp-snippets-insert-perl-impl %[
> +     set-register x nop
> +     evaluate-commands %sh[ # $kak_quoted_selections
> +-        perl -e '
> ++        @perl@ -e '

Same here.

From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 13:52:38 +0000
Message-ID: <343184.rc1771490152@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1770742828@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1770742828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1771490152
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildInputs = [
> +    openssl
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "Open-source language server that serves as a backend for AI-powered functionality";
> +    homepage = "https://github.com/SilasMarvin/lsp-ai";

If upstream doesn't provide it. Then don't add it.

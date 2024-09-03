From: "lytedev" <lytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jinja-lsp: init at 0.1.81
Date: Tue, 03 Sep 2024 14:53:28 +0000
Message-ID: <338003.rc1742216540@nixpkgs.nixlore.dev>
In-Reply-To: <338003.rc1741399013@nixpkgs.nixlore.dev>
References: <338003@nixpkgs.nixlore.dev> <338003.rc1741399013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338003#discussion_r1742216540
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-2xXztfLpE7ikE7ICUZVp//6tt9K0ILRFOmFLyH7DLsQ=";
> +  };
> +
> +  cargoHash = "sha256-vMoDbUDImDp+DPjS0rfJD9hYUa79bKsDUyAhAZvEyxA=";
> +
> +  meta = with lib; {
> +    description = "jinja-lsp enhances minijinja development experience by providing Helix/Nvim users with advanced features such as autocomplete, syntax highlighting, hover, goto definition, code actions and linting.";
> +    homepage = "https://github.com/uros-5/jinja-lsp";

Thank you for the callout! It doesn't look like this project has _much_ in the way of a changelog, but there seem to be occasional notes on their GitHub releases page. I'll get this added.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lltex-ls-plus: init at 17.0.1; vscode-extensions.ltex-plus.vscode-ltex-plus: init at 14.0.2
Date: Wed, 04 Dec 2024 18:12:55 +0000
Message-ID: <342724.rc1870052415@nixpkgs.nixlore.dev>
In-Reply-To: <342724.patch.2038eda32702@nixpkgs.nixlore.dev>
References: <342724@nixpkgs.nixlore.dev> <342724.patch.2038eda32702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342724#discussion_r1870052415
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    wrapProgram $out/bin/ltex-cli-plus --set JAVA_HOME "${jre_headless}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ltex-plus.github.io/ltex-plus/";
> +    description = "Grammar/Spell Checker Using LanguageTool with Support for LaTeX, Markdown, and Others";

```suggestion
    description = "Grammar and spell checker using LanguageTool with support for LaTeX, Markdown, and more";
```

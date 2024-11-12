From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 19:56:09 +0000
Message-ID: <355405.rc1838692588@nixpkgs.nixlore.dev>
In-Reply-To: <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev> <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405#discussion_r1838692588
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "Go manage your Ollama models";
> +    homepage = "https://github.com/sammcj/gollama";
> +    changelog = "https://github.com/sammcj/gollama/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "gollama";

Shouldnt platforms be included in the meta 

```suggestion
    mainProgram = "gollama";
    platforms = platforms.linux ++ platforms.darwin;
```

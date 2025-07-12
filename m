From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-i18n: init at 2.6.0
Date: Sat, 12 Jul 2025 20:28:36 +0000
Message-ID: <424323.rc2202906757@nixpkgs.nixlore.dev>
In-Reply-To: <424323.patch.5928307ebce0@nixpkgs.nixlore.dev>
References: <424323@nixpkgs.nixlore.dev> <424323.patch.5928307ebce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424323#discussion_r2202906757
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-i18n/package.nix b/pkgs/by-name/go/go-i18n/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  subPackages = [
> +    "goi18n"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/nicksnyder/go-i18n/releases/tag/${finalAttrs.version}";
> +    description = "Translate your Go program into multiple languages.";

```suggestion
    description = "Translate your Go program into multiple languages";
```

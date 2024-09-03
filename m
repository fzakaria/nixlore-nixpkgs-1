From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.latexrestricted: init at 0.4.0; latexminted: 0.1.0b9 -> 0.1.0b16
Date: Tue, 03 Sep 2024 23:20:11 +0000
Message-ID: <339361.rc1742804722@nixpkgs.nixlore.dev>
In-Reply-To: <339361.patch.4e57ff32d99e@nixpkgs.nixlore.dev>
References: <339361@nixpkgs.nixlore.dev> <339361.patch.4e57ff32d99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339361#discussion_r1742804722
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latexrestricted/default.nix b/pkgs/development/python-modules/latexrestricted/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/gpoore/latexrestricted";
> +    description = "Python library for creating executables compatible with LaTeX restricted shell escape";

```suggestion
    description = "Python library for creating executables compatible with LaTeX restricted shell escape";
    changelog = "https://github.com/gpoore/latexrestricted/blob/v${version}/CHANGELOG.md";
```

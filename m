From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.markdown: 3.4.4 -> 3.5.1
Date: Mon, 27 Nov 2023 01:45:11 +0000
Message-ID: <270311.rc1405541147@nixpkgs.nixlore.dev>
In-Reply-To: <270311.patch.1b60bfc14657@nixpkgs.nixlore.dev>
References: <270311@nixpkgs.nixlore.dev> <270311.patch.1b60bfc14657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270311#discussion_r1405541147
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
> @@ -38,7 +36,7 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "markdown" ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/Python-Markdown/markdown/blob/${src.rev}/docs/change_log/index.md";
> +    changelog = "https://github.com/Python-Markdown/markdown/blob/3.5.1/docs/changelog.md";

```suggestion
    changelog = "https://github.com/Python-Markdown/markdown/blob/${src.rev}/docs/changelog.md";
```

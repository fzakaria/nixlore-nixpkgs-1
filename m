From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Tue, 23 Jul 2024 20:35:32 +0000
Message-ID: <328747.rc1688684792@nixpkgs.nixlore.dev>
In-Reply-To: <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev> <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#discussion_r1688684792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  disabledTests = [
> +  ];
> +
> +  pythonImportsCheck = [ "mdformat_gfm_alerts" ];
> +
> +  meta = with lib; {
> +    description = "Format 'GitHub Markdown Alerts,' which use blockquotes to render admonitions";
> +    homepage = "https://github.com/KyleKing/mdformat-gfm-alerts";

```suggestion
    homepage = "https://github.com/KyleKing/mdformat-gfm-alerts";
    changelog = "https://github.com/KyleKing/mdformat-gfm-alerts/releases/tag/v${version}";
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Sun, 04 Aug 2024 01:57:44 +0000
Message-ID: <328747.rc1702959666@nixpkgs.nixlore.dev>
In-Reply-To: <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev> <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#discussion_r1702959666
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "mdformat_gfm_alerts" ];
> +
> +  meta = with lib; {
> +    description = "Format 'GitHub Markdown Alerts,' which use blockquotes to render admonitions";

```suggestion
    description = "Format 'GitHub Markdown Alerts', which use blockquotes to render admonitions";
```

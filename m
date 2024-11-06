From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Wed, 06 Nov 2024 17:30:09 +0000
Message-ID: <353183.rc1831452364@nixpkgs.nixlore.dev>
In-Reply-To: <353183.patch.6487438e9980@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.patch.6487438e9980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1831452364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeCheckInputs = [
> +    jsondiff
> +    pytestCheckHook
> +    requests
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/DS4SD/docling-core/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/DS4SD/docling-core/blob/v${version}/CHANGELOG.md";
```

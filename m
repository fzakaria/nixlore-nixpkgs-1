From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bobgen: init at 0.42.0
Date: Fri, 04 Jul 2025 05:00:14 +0000
Message-ID: <420450.rc2184405778@nixpkgs.nixlore.dev>
In-Reply-To: <420450.patch.44ec67a335e1@nixpkgs.nixlore.dev>
References: <420450@nixpkgs.nixlore.dev> <420450.patch.44ec67a335e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420450#discussion_r2184405778
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobgen/package.nix b/pkgs/by-name/bo/bobgen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generates an ORM for Go based on a database schema";
> +    homepage = "https://github.com/stephenafamo/bob";
> +    changelog = "https://github.com/stephenafamo/bob/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/stephenafamo/bob/releases/tag/${finalAttrs.src.tag}";
```

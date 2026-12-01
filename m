From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-mcp: init at 0.7.1
Date: Tue, 01 Dec 2026 13:32:20 +0000
Message-ID: <596104.rc4754871115@nixpkgs.nixlore.dev>
In-Reply-To: <596104@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104#discussion_r4754871115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201133220.aE741GEyaeMTpKzbU0oCeCW8_fn64x926RvHaosX5TU@z>

> diff --git a/pkgs/by-name/pa/paperlessMCP/package.nix b/pkgs/by-name/pa/paperlessMCP/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "barryw";
> +    repo = "PaperlessMCP";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-16r4TB61hrRVQNl6XtPoz72SfBgVo2YRL+9q580Gd7Y=";
> +  };
> +
> +  doCheck = true;
> +  # The `version Checkbook` is in this case not possible, because `paperlessMCP` has no cli

```suggestion
  # The `versionCheckHook` is not possible because there is no cli
```

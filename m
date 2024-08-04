From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Sun, 04 Aug 2024 14:03:47 +0000
Message-ID: <296424.rc1703217924@nixpkgs.nixlore.dev>
In-Reply-To: <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1703217924
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  env = { ZSTD_SYS_USE_PKG_CONFIG = true; };
> +
> +  meta = {
> +    description = "CSVs sliced, diced & analyzed";
> +    homepage = "https://github.com/jqnatividad/qsv";
> +    changelog = "https://github.com/jqnatividad/qsv/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ detroyejr ];

```suggestion
    maintainers = with lib.maintainers; [ detroyejr uncenter ];
```
Would you be okay with me being maintainer as well?

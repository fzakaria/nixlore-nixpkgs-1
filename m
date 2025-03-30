From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 09:56:24 +0000
Message-ID: <394552.rc2020113390@nixpkgs.nixlore.dev>
In-Reply-To: <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020113390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    "test_summarize_pipeline_diamond"
> +    "test_summarize_strip_output"
> +  ];
> +
> +  meta = {
> +    description = "pyotb is a python extension of Orfeo Toolbox";
> +    homepage = "https://github.com/orfeotoolbox/pyotb";
> +    changelog = "https://github.com/orfeotoolbox/pyotb/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/orfeotoolbox/pyotb/tag/${version}";
```

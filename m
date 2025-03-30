From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 11:49:36 +0000
Message-ID: <394552.rc2020136008@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020113390@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020136008
X-GitHub-Login: daspk04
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

Updated!

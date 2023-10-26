From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:06:13 +0000
Message-ID: <263048.rc1372757136@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.3aab2bc41924@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.3aab2bc41924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372757136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -14,24 +14,25 @@
> [...]
> +  # The repo was moved from PyTorchLightning/metrics to Lightning-AI/torchmetrics
>    src = fetchFromGitHub {
> -    owner = "PyTorchLightning";
> -    repo = "metrics";
> -    rev = "refs/tags/v${version}";
> +    owner = "Lightning-AI";
> +    repo = "torchmetrics";
> +    rev = "v${version}";

Please revert rev

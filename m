From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Fri, 18 Oct 2024 09:33:04 +0000
Message-ID: <349472.rc1806193208@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.9e79075ad9f6@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.9e79075ad9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1806193208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [
> +    "submitit"
> +  ];
> +
> +  meta = {
> +    description = "Python 3.8+ toolbox for submitting jobs to Slurm";
> +    homepage = "https://github.com/facebookincubator/submitit";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/facebookincubator/submitit";
    changelog = "https://github.com/facebookincubator/submitit/releases/tag/${version}";
    license = lib.licenses.mit;
```

Same for `torchbench`.

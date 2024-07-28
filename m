From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.finetuning-scheduler: init at 2.3.3
Date: Sun, 28 Jul 2024 22:59:02 +0000
Message-ID: <318695.rc1694353816@nixpkgs.nixlore.dev>
In-Reply-To: <318695.patch.bde552884537@nixpkgs.nixlore.dev>
References: <318695@nixpkgs.nixlore.dev> <318695.patch.bde552884537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318695#discussion_r1694353816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # slightly exceeds numerical tolerance on aarch64-linux:
> +    "test_fts_frozen_bn_track_running_stats"
> +  ];
> +
> +  pythonImportsCheck = [ "finetuning_scheduler" ];
> +
> +  meta = {
> +    description = "A PyTorch Lightning extension for foundation model experimentation with flexible fine-tuning schedules";

```suggestion
    description = "PyTorch Lightning extension for foundation model experimentation with flexible fine-tuning schedules";
```

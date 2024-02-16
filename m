From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.argparse-manpage: init at 4.5
Date: Fri, 16 Feb 2024 12:50:43 +0000
Message-ID: <289120.rc1492415242@nixpkgs.nixlore.dev>
In-Reply-To: <289120.patch.9c3c63a10d6f@nixpkgs.nixlore.dev>
References: <289120@nixpkgs.nixlore.dev> <289120.patch.9c3c63a10d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289120#discussion_r1492415242
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argparse-manpage/default.nix b/pkgs/development/python-modules/argparse-manpage/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Automatically build man-pages for your Python project";
> +    homepage = "https://github.com/praiskup/argparse-manpage";
> +    changelog = "https://github.com/praiskup/argparse-manpage/blob/${src.rev}/NEWS";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ nickcao ];

```suggestion
    maintainers = with maintainers; [ nickcao ];
    mainProgram = "argparse-manpage";
```
I think setting meta.mainProgram is useful.

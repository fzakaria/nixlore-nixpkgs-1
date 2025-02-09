From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Sun, 09 Feb 2025 14:50:23 +0000
Message-ID: <357554.rc1948124931@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1948124931
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "watchdog"
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    rich
> +    rich-argparse
> +    argh
> +    pkgs.brei

```suggestion
    brei
```

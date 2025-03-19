From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Wed, 19 Mar 2025 07:30:52 +0000
Message-ID: <391087.rc2002630839@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002630839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -36,10 +36,9 @@ jobs:
>            echo "targetRev=$targetRev" >> "$GITHUB_ENV"
>            echo "target=$target" >> "$GITHUB_ENV"
>  
> -      - name: Get Nixpkgs revision for nixfmt
> +      - name: Get Nixpkgs revision for keep-sorted

Was this change unintended?

```suggestion
      - name: Get Nixpkgs revision for nixfmt
```

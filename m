From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Mon, 22 Sep 2025 23:50:20 +0000
Message-ID: <421686.rc2370659272@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2370659272
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/update.sh b/pkgs/by-name/ty/typst-full/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +        echo "Failed to replace version '$currentVersion' to '$latestVersion' in '$packageNix'!"
> +        exit 1
> +    fi
> +
> +    echo "[{\"attrPath\":\"typst-full\",\
> +\"oldVersion\":\"$currentVersion\",\
> +\"newVersion\":\"$latestVersion\",\
> +\"files\":[\"$packageMeta\",\"$packageNix\"]}]"

```suggestion
```
no need
